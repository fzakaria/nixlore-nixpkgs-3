From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle dist - Failed to load native library 'libnative-platform.so' for Linux amd64
Date: Wed, 07 Feb 2018 17:59:43 +0000
Message-ID: <34707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34707
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build a Freeplane derivation based on Freemind, see: https://github.com/razvan-panda/nixpkgs/blob/freeplane/pkgs/applications/misc/freeplane/default.nix

    { stdenv, fetchurl, jdk, jre, gradle }:

    stdenv.mkDerivation rec {
      name = "freeplane-${version}";
      version = "1.6.13";

      src = fetchurl {
        url = "mirror://sourceforge/project/freeplane/freeplane%20stable/freeplane_src-${version}.tar.gz";
        sha256 = "0aabn6lqh2fdgdnfjg3j1rjq0bn4d1947l6ar2fycpj3jy9g3ccp";
      };

      buildInputs = [ jdk gradle ];

      buildPhase = "gradle dist";

      installPhase = ''
        mkdir -p $out/{bin,nix-support}
        cp -r ../bin/dist $out/nix-support
        sed -i 's/which/type -p/' $out/nix-support/dist/freeplane.sh

        cat >$out/bin/freeplane <<EOF
        #! /bin/sh
        JAVA_HOME=${jre} $out/nix-support/dist/freeplane.sh
        EOF
        chmod +x $out/{bin/freeplane,nix-support/dist/freeplane.sh}
      '';

      meta = with stdenv.lib; {
        description = "Mind-mapping software";
        homepage = https://www.freeplane.org/wiki/index.php/Home;
        license = licenses.gpl2Plus;
        platforms = platforms.linux;
      };
    }

During the gradle build step it is throwing the following error:

> building path(s)
> ‘/nix/store/9dc1x2aya5p8xj4lq9jl0xjnf08n7g6l-freeplane-1.6.13’
> unpacking sources unpacking source archive
> /nix/store/c0j5hgpfs0agh3xdnpx4qjy82aqkiidv-freeplane_src-1.6.13.tar.gz
> source root is freeplane-1.6.13 setting SOURCE_DATE_EPOCH to timestamp
> 1517769626 of file freeplane-1.6.13/gitinfo.txt patching sources
> configuring no configure script, doing nothing building
>
> FAILURE: Build failed with an exception.
>
> * What went wrong: Failed to load native library 'libnative-platform.so' for Linux amd64.
>
> * Try: Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. builder for ‘/nix/store/id4vfk3r6fd4zpyb15dq9xfghf342qaa-freeplane-1.6.13.drv’
> failed with exit code 1 error: build of
> ‘/nix/store/id4vfk3r6fd4zpyb15dq9xfghf342qaa-freeplane-1.6.13.drv’
> failed

Running `gradle dist` from terminal works fine. I'm guessing that maybe one of the globally installed Nix packages provides a fix to the issue and they are not visible during the build.

I searched a lot but couldn't find any working solution. For example, removing the `~/.gradle` folders didn't help.

To reproduce the issue just `git clone https://github.com/razvan-panda/nixpkgs`, checkout the freeplane branch and run `nix-build -A freeplane` in the root of the repository.

More information in SO question comments: https://stackoverflow.com/q/48652914/750216

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2905.c1d9aff56e0 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixpkgs-unstable-18.03pre126798.42b9b8f7c86, nixos-17.09.2905.c1d9aff56e0, nixos-unstable-18.03pre118631.66b63d2f5a"`
 - channels(neo): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34707
