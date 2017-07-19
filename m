From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_houdini:_change_sha256,_add_missing_libs,_fix_l?= =?utf-8?q?icense_dir_patch,_fix_=E2=80=A6?=
Date: Wed, 19 Jul 2017 06:40:32 +0000
Message-ID: <27480.rc128163909@nixpkgs.nixlore.dev>
In-Reply-To: <27480.patch.c4ea2d0b4791@nixpkgs.nixlore.dev>
References: <27480@nixpkgs.nixlore.dev> <27480.patch.c4ea2d0b4791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27480#discussion_r128163909
X-GitHub-Login: Mic92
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

Is changing licensing scheme the reason they broke checksums? I am not sure how insightful a request towards support@sidefx.com would be to ask, if they plan to continue this practice in future.
