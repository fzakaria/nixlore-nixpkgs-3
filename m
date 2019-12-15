From: "Enteee" <Enteee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Sun, 15 Dec 2019 13:32:28 +0000
Message-ID: <75522.rc357979152@nixpkgs.nixlore.dev>
In-Reply-To: <75522.rc356871877@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.rc356871877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r357979152
X-GitHub-Login: Enteee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/bin
>      mkdir -p $out/lib
>      mkdir -p $out/share
> +
>      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
>      cp -r $sourceRoot/opt/hopper-${rev}/lib $out

* libBlocksRuntime.so.0
  - [x] copy
* libdispatch.so.0.1.3.1
  - [x] copy
* libform.so.5
  - [ ] copy
  - [x] ncurses5.out
  - [ ] (gcc-arm-embedded-4_9.out)
  - [ ] (androidStudioPackages.dev.out)
  - [ ] (androidStudioPackages.canary.out)
  - [ ] (android-studio.out)
  - [ ] (androidStudioPackages.beta.out)
* libgnustep-base.so.1.24.9
  - [x] copy
* libHopperCore.so
  - [x] copy
* libkqueue.so.0
  - [x] copy
* libncurses.so.5
  - [ ] copy
  - [ ] scilab-bin.out
  - [x] ncurses5.out
  - [ ] (gcc-arm-embedded-4_9.out)
  - [ ] (androidStudioPackages.dev.out)
  - [ ] (androidStudioPackages.canary.out)
  - [ ] (android-studio.out)
  - [ ] (androidStudioPackages.beta.out)
* libobjc.so.4.6
  - [ ] copy
  - [x] gnustep.libobjc.out
* libobjcxx.so.4.6
  - [x] copy
* libpthread_workqueue.so.0
  - [x] copy
* libtinfo.so.5
  - [ ] copy
  - [ ] tlf.out
  - [x] ncurses5.out
  - [ ] (gcc-arm-embedded-4_9.out)
  - [ ] jetbrains.clion.out
  - [ ] arduino-core.out
  - [ ] arduino.out
  - [ ] (androidStudioPackages.dev.out)
  - [ ] (androidStudioPackages.canary.out)
  - [ ] (android-studio.out)
  - [ ] (androidStudioPackages.beta.out)


generated with:

```
for l in *; do [ -L "${l}" ] && continue; echo "* ${l}"; echo "  - [ ] copy"; nix-locate -1 -w "${l}" | sed -e 's/^/  - [ ] /' ; done | xclip
```
