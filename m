From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systems: Allow detection of powerpc and sparc
Date: Thu, 26 Jul 2018 13:42:49 +0000
Message-ID: <44124.rc205461097@nixpkgs.nixlore.dev>
In-Reply-To: <44124.patch.7cc62144b294@nixpkgs.nixlore.dev>
References: <44124@nixpkgs.nixlore.dev> <44124.patch.7cc62144b294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44124#discussion_r205461097
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -185,6 +185,8 @@ stdenv.mkDerivation {
>            "mips64"   = "btsmip";
>            "mips64el" = "ltsmip";
>          }.${targetPlatform.parsed.cpu.name}
> +      else if targetPlatform.isPowerPC then "powerpc"

this bit just seemed missing
