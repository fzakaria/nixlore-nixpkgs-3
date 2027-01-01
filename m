From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-musl build and avoid leaking build bash, add maintainer
Date: Fri, 01 Jan 2027 16:30:45 +0000
Message-ID: <593013.rc5117634632@nixpkgs.nixlore.dev>
In-Reply-To: <593013.patch.8670bdb01810@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev> <593013.patch.8670bdb01810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013#discussion_r5117634632
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101163045.804vnI70a0f01TZF3Jr8Cvgb89Gc90-2VM5dD0fGaVk@z>

> diff --git a/pkgs/by-name/gr/grub2/package.nix b/pkgs/by-name/gr/grub2/package.nix
> @@ -326,6 +328,9 @@ stdenv.mkDerivation rec {
>  
>      patchShebangs $out/lib/grub/*/modinfo.sh
>      sed -i $out/lib/grub/*/modinfo.sh -e "/grub_target_cppflags=/ s|'.*'|' '|"
> +  ''
> +  + lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
> +    sed -i "1s|^#!.*|#!${runtimeShell}|" $out/lib/grub/*/modinfo.sh

These all get generated from `/grub-core/modinfo.sh.in` I think? So we could prolly just do:


```suggestion
    substituteInPlace grub-core/modinfo.sh.in \
      --replace-fail '#!@BUILD_SHEBANG@' '#!${runtimeShell}'
```

? (and then move this up into the patch phase ofc)

(I don't *think* `BUILD_SHEBANG` in general can be changed to `runtimeShell`, as it's also used in other scripts that get run at build time? I haven't poked at that though)
