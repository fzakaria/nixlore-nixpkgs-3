From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Static proot, wafHook cross compilation
Date: Thu, 28 Mar 2019 21:42:25 +0000
Message-ID: <58504.rc270210564@nixpkgs.nixlore.dev>
In-Reply-To: <58504.rc270208618@nixpkgs.nixlore.dev>
References: <58504@nixpkgs.nixlore.dev> <58504.rc270208618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58504#discussion_r270210564
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6366,7 +6366,11 @@ in
>    waf = callPackage ../development/tools/build-managers/waf { python = python3; };
>    wafHook = makeSetupHook {
>      deps = [ python ];
> -    substitutions = { inherit waf; };
> +    substitutions = {
> +      inherit waf;
> +      crossFlags = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform)
> +        ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';

If I understand correctly, this will only be built when one cross-builds a derivation using wafHook, so this is pretty optimal.
```
~/src/nixpkgs static-proot* 
$   nix-store -qR $(nix-instantiate . -A pkgsCross.raspberryPi.talloc) | grep qemu
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/7s9kxar0nh6d6nzri342ynpfpxniwq1b-fix-qemu-ga.patch
/nix/store/pgkjdxzpglzfj5hpjim1p1m8bipx9hmj-qemu-3.1.0.tar.bz2.drv
/nix/store/3pjswv7hpf0z4avx11dp16rb9wfwpppg-qemu-3.1.0.drv
                                                                                                                                                                                                       
~/src/nixpkgs static-proot* 
$   nix-store -qR $(nix-instantiate . -A talloc) | grep qemu 
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
```
