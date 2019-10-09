From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc-iconv does not build using a custom store location
Date: Wed, 09 Oct 2019 13:32:37 +0000
Message-ID: <70856.c540002452@nixpkgs.nixlore.dev>
In-Reply-To: <70856@nixpkgs.nixlore.dev>
References: <70856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70856#issuecomment-540002452
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simpler step to reproduce::

1. Start the docker image, is a little big but contains the GCC alredy:
`docker run -it siscia/nix-ubuntu-gcc:latest`
2. Use the `ubuntu` user:
`su - ubuntu`
3. check that is actually able to install stuff, indeed we installed gcc:
`nix-env -q`
4. Try to install libiconv:
`nix-env -i libiconv`
5. Having it fails with something like:

```
checking for references to /build/ in /cvmfs/packages.redbeardlab.com/nix/store/achg5k3vsdi98qk9ydh0sbrsq2b508nw-bootstrap-stage4-gcc-wrapper-7.4.0...
building '/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv'...
unpacking sources
variable $src or $srcs should point to the source
builder for '/cvmfs/packages.redbeardlab.com/nix/store/fa010zi44ghgaksx32bzginmipplka82-glibc-iconv-2.27.drv' failed with exit code 1
building '/cvmfs/packages.redbeardlab.com/nix/store/88rn21amffzvj156n9r4jnpxqzk28km7-bootstrap-stage4-stdenv-linux.drv'...
cannot build derivation '/cvmfs/packages.redbeardlab.com/nix/store/1z99w75jq7zp61zfmwa004cv0ysgbafr-gnugrep-3.3.drv': 1 dependencies couldn't be built
cannot build derivation '/cvmfs/packages.redbeardlab.com/nix/store/kly2gfcv9d6ckr0ls44rzad6d5cxzyf0-gcc-wrapper-7.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/cvmfs/packages.redbeardlab.com/nix/store/99nnlfn2rwvwa4i3nmhvwjdc4a0x917g-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/cvmfs/packages.redbeardlab.com/nix/store/zv63miikwbsr5sqpm8qchlndkn0p59f1-stdenv-linux.drv': 1 dependencies couldn't be built
cannot build derivation '/cvmfs/packages.redbeardlab.com/nix/store/bydvww6rxh4bglbnjqh6iws4pl15ix36-libiconv-1.15.drv': 1 dependencies couldn't be built
error: build of '/cvmfs/packages.redbeardlab.com/nix/store/bydvww6rxh4bglbnjqh6iws4pl15ix36-libiconv-1.15.drv' failed

```
