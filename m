From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] full nixos inside docker
Date: Mon, 25 Aug 2014 10:09:30 +0000
Message-ID: <3779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3779
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is first attempt to run full nixos inside docker. You will need docker 1.2.0(already meged into master), because of support of adding capabilities to containers. Currenty it should not be possible to run these images on docker virtualization providers, because docker was, but does not have patch for systemd included anymore, because of (for my opinion) not so relevant non systemd related bugs(see: https://github.com/docker/libcontainer/pull/30 and https://github.com/docker/docker/issues/3629).
- To build docker base image use:

```
export NIXOS_CONFIG=$(pwd)/modules/virtualisation/docker-image.nix
nix-build . -A config.system.build.dockerImage
```
- To import image to docker(docker daemon must be running):

```
cat result/tarball/nixos-system-x86_64-linux.tar.xz| sudo docker import - nixos
```
- To start it:

```
sudo docker/bin/docker run -t -i --cap-add=SYS_ADMIN --cap-add=SYS_RESOURCE -e "container=docker" nixos /bin/init
```

As soon as docker will be patched to have cgroups mounted, i will make it run without these additional flags.

UPDATE: I still have to figure out how to push new base image to docker image repos

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3779
base-commit: 8cb6d1ebb321a473b0fdb1888e285b292257abd1
