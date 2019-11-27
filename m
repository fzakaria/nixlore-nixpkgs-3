From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildUBoot: allow passing custom src
Date: Wed, 27 Nov 2019 20:59:08 +0000
Message-ID: <74363.rc351495177@nixpkgs.nixlore.dev>
In-Reply-To: <74363.rc351493787@nixpkgs.nixlore.dev>
References: <74363@nixpkgs.nixlore.dev> <74363.rc351493787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74363#discussion_r351495177
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -4,24 +4,27 @@
> [...]
> +  , defconfig
> +  , extraConfig ? ""
> +  , extraPatches ? []
> +  , extraMakeFlags ? []
> +  , extraMeta ? {}
> +  , ... } @ args: stdenv.mkDerivation ({
>      pname = "uboot-${defconfig}";
>      inherit version;

right, missed that during the refactoring. Updated.
