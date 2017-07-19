From: "canndrew" <canndrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_houdini:_change_sha256,_add_missing_libs,_fix_l?= =?utf-8?q?icense_dir_patch,_fix_=E2=80=A6?=
Date: Wed, 19 Jul 2017 11:25:59 +0000
Message-ID: <27480.rc128219574@nixpkgs.nixlore.dev>
In-Reply-To: <27480.rc128163909@nixpkgs.nixlore.dev>
References: <27480@nixpkgs.nixlore.dev> <27480.rc128163909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27480#discussion_r128219574
X-GitHub-Login: canndrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/houdini/runtime.nix b/pkgs/applications/misc/houdini/runtime.nix
> @@ -50,11 +58,13 @@ stdenv.mkDerivation rec {
>                        --no-root-check \
>                        --accept-EULA \
>                        $out
> -    sed -i "s|/usr/lib/sesi|${license_dir}|g" $out/houdini/Licensing.opt
> +    echo -e "localValidatorDir = ${license_dir}\nlicensingMode = localValidator" > $out/houdini/Licensing.opt

I don't think it's related. Making the license checker happy was the main chore in writing this package in the first place. I stopped fiddling with things as soon as it started working on my system, @antonxy is just removing a redundant hack that I left in and changing a config option that should have been changed. (I wonder why it worked without that change on my box though?)
