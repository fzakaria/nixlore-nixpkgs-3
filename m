From: "tanasu" <tanasu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to package nvidia-docker tool for portable distribution
Date: Mon, 07 Aug 2017 00:56:20 +0000
Message-ID: <27999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27999
X-GitHub-Login: tanasu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I cannot build the [nvidia-docker](https://github.com/NVIDIA/nvidia-docker) project without resorting to various hacks that are likely not portable or acceptable for other systems. Although I'm new to NixOS, by following what seem to be standard packaging techniques for writing build expressions, I ran into various issues described below. I was hoping that someone could explain better solutions to these issues that could then potentially be used to develop a package that could be further distributed.

I tried both downloading/patching pre-built binaries, and building from source.

#### Using pre-built binaries

When working with the pre-built binaries I had the following problems with the build process:

1. The source code has [hard coded](https://github.com/NVIDIA/nvidia-docker/blob/master/src/ldcache/ldcache.go#L15) the location of an expected ld.so.cache file to be "/etc/ld.so.cache". It seems like NixOS in particular doesn't make use of ld.so.cache but still has the ldconfig tool available to generate it (I don't fully understand this). By default the nvidia libraries are not included in the generated libraries but they can be specified by providing an ld.so.conf file with lines giving paths to their corresponding lib directories. However, when running ldconfig I get error messages for all the patched nvidia libraries like the following (one for each corresponding library):

    `ldconfig: file /usr/local/nvidia/lib/libcuda.so.375.66 is truncated`
    (Note that for reasons described below I copied these libraries from /nix/store to /usr/local)

    The resulting ld.so.cache file does not include the nvidia libraries that I think were patched when built with nix using the [patchelf](https://github.com/NixOS/patchelf) utility at version 0.9. This led me to manually create an ld.so.cache file that included these libraries for my machine (wrote a small python script to generate it based on what I could find was the binary format which I think essentially defines a mapping between library basenames to full paths along with various flags and metadata).

2. The architecture of the nvidia-docker tool requires that all the nvidia binaries and libraries reside on the same filesystem partition as the directory in which docker volumes are mounted. This is because one cannot create hard mounts across different filesystem layers. Since /nix/store is basically a separate read-only filesystem, one can't have nvidia-docker save volumes to it. On the other hand, the build script cannot access directories that are outside of /nix/store. This required me to copy the nvidia binaries (i.e. nvidia-smi) and libraries to /usr/local/nvidia and update my path to include /usr/local/nvidia/bin. Also, all the nvidia libraries in the aforementioned ld.so.cache pointed to /usr/local/nvidia/lib64 in this case.

After these changes I was able to run the nvidia-docker-plugin without an error with volumes stored at /var/lib/nvidia-docker/volumes. Within the docker containers, however, ldconfig still complains with the same truncation error (after an apt-get install for example) but otherwise GPUs are accessible and functional.

#### Building from source

When building from source I had the following problems:

1. One of the nixbld users needs either to be able to run sudo or be in the docker group to allow for the build routine to have access to a running docker daemon to build the binaries using a container (which is the method used by the provided Makefile). I tried the second option as running sudo in nix seems to be intentionally unsupported and in this case unnecessary for anything else.

Building from source allows for modification of some of the hard coded variables such as the location of the ld.so.cache file, however, it still has all the same problems as using the pre-built binaries as well.

I'm not sure if this type of build process could be considered supported by nix as access to docker is something that requires additional privileges of some sort?

### Steps to reproduce

I used the following build expression and build script for the pre-built binaries:

*default.nix*
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "nvidia-docker-1.0.1";

  src = fetchurl {
    url = "https://github.com/NVIDIA/nvidia-docker/releases/download/v1.0.1/nvidia-docker_1.0.1_amd64.tar.xz";
    sha256 = "0dz26is7wssph1s87221z8d8plj47lzr4hnw0spvrj2rsw70kvms";
  };

  buildInputs = [ cudatoolkit docker ];

  builder = ./bin_builder.sh;

  meta = {
    description = "Docker Engine Utility for NVIDIA GPUs";
    homepage = https://github.com/NVIDIA/nvidia-docker;
    license = "BSD-3-Clause";
  };
}
```
---

*bin_builder.sh*
```bash
source $stdenv/setup

function unpackPhase {
  tar -xvf $src
  cd nvidia-docker
}

function installPhase {
  mkdir -p $out/bin
  mv * $out/bin
}

function fixupPhase {
  for binary in $out/bin/*; do
    patchelf --set-interpreter $(ldconfig -v 2> /dev/null | head -1 | sed 's/.$//')/ld-linux-x86-64.so.2 $binary
    patchelf --set-rpath $(ldconfig -v 2> /dev/null | head -1 | sed 's/.$//') $binary
  done
}

unpackPhase
installPhase
fixupPhase
```
I put these two files in the same directory and ran `nix-env --install --file default.nix`.

---

I used the following build expression and build script to build from source:

*default.nix*
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "nvidia-docker-1.0.1";

  src = fetchurl {
    url = "https://github.com/NVIDIA/nvidia-docker/archive/v1.0.1.tar.gz";
    sha256 = "1kcawdcb49ri5rvzj6j2qa7yp3xfdi8j0wrgxb1kanfwz9bz0z5v";
  };

  buildInputs = [ cudatoolkit docker ];

  builder = ./builder.sh;

  meta = {
    description = "Docker Engine Utility for NVIDIA GPUs";
    homepage = https://github.com/NVIDIA/nvidia-docker;
    license = "BSD-3-Clause";
  };
}
```
---

*builder.sh*
```bash
source $stdenv/setup

function unpackPhase {
  tar -xvf $src
  cd nvidia-docker-1.0.1
}

function patchPhase {
  sed --in-place "s|\"/etc/ld.so.cache\"|\"/usr/local/nvidia/etc/ld.so.cache\"|" src/ldcache/ldcache.go
  sed --in-place "s|/usr/local|\"${out}\"|" Makefile
}

function buildPhase {
  make
}

function installPhase {
  make install
}

function fixupPhase {
  for binary in $out/bin/*; do
    patchelf --set-interpreter $(ldconfig -v 2> /dev/null | head -1 | sed 's/.$//')/ld-linux-x86-64.so.2 $binary
    patchelf --set-rpath $(ldconfig -v 2> /dev/null | head -1 | sed 's/.$//') $binary
  done
}

unpackPhase
patchPhase
buildPhase
installPhase
fixupPhase
```
In this case I added the nixbld1 user to the docker group with the following command `sudo gpasswd --add nixbld1 docker`. Then similarly, I put these two files in the same directory and ran `nix-env --install --file default.nix`. After installation I also ran `sudo gpasswd --delete nixbld1 docker`.

---

After the build process for both cases I generated the ld.so.cache manually in a likely unportable way. I can upload further info if requested. When using pre-built binares I placed the file in /etc/ld.so.cache while when using the source I placed it in /usr/local/nvidia/etc/ld.so.cache.

For testing I ran the following commands in succession:

1. `sudo nvidia-docker-plugin` which logs to stdout and stderr and manages the nvidia volumes for containers.
2. `sudo nvidia-docker run --rm nvidia/cuda nvidia-smi` which should print out GPU info.

## Technical details

* System: 17.03.1645.08bc48049c (Gorilla)
* Nix version: 1.12pre5511_c94f3d55
* Nixpkgs version: "17.03.1645.08bc48049c"
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27999
