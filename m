From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: enable on 32bit x86
Date: Mon, 30 Jul 2018 12:49:22 +0000
Message-ID: <44229.rc206120026@nixpkgs.nixlore.dev>
In-Reply-To: <44229.rc206117542@nixpkgs.nixlore.dev>
References: <44229@nixpkgs.nixlore.dev> <44229.rc206117542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44229#discussion_r206120026
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/rr/default.nix b/pkgs/development/tools/analysis/rr/default.nix
> @@ -51,6 +51,6 @@ stdenv.mkDerivation rec {
>  
>      license = "custom";
>      maintainers = with stdenv.lib.maintainers; [ pierron thoughtpolice ];
> -    platforms = ["x86_64-linux"];
> +    platforms = stdenv.lib.platforms.x86;

Hmm.

*looks*

hahaha: from the 5.1.0 release notes:

> No 32-bit release packages included because my 32-bit VM broke. Let's see if anyone complains.
