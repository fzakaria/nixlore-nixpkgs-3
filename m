From: "hchokshi" <hchokshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiowaqi: 3.1.0 -> 3.1.0-unstable-2026-12-11
Date: Tue, 29 Dec 2026 21:42:36 +0000
Message-ID: <607653.rc5091463240@nixpkgs.nixlore.dev>
In-Reply-To: <607653.patch.ed16404a1291@nixpkgs.nixlore.dev>
References: <607653@nixpkgs.nixlore.dev> <607653.patch.ed16404a1291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607653#discussion_r5091463240
X-GitHub-Login: hchokshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiowaqi/default.nix b/pkgs/development/python-modules/aiowaqi/default.nix
> @@ -1,43 +1,38 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "joostlek";
>      repo = "python-waqi";
> -    tag = "v${version}";
> -    hash = "sha256-YWTGEOSSkZ0XbZUE3k+Dn9qg8Pmwip9wCp8e/j1D9io=";
> +    rev = "5701884326b51e7c1796255cf5d32e3fbeacbd8c";
> +    hash = "sha256-iaAhtYzhHYFTGPAa0GqSUJ+FMKl1ibK+WvygE+O0y3g=";

Code diff https://github.com/joostlek/python-waqi/compare/v3.1.0...5701884326b51e7c1796255cf5d32e3fbeacbd8c shows minimal changes apart from test/build infra.

All changes under `src/` are equivalent and non-breaking (e.g. formatting, sorting exports, non-semantic type annotation updates).

Tests switched from `aresponses` to `aiointercept` but assertions/coverage are identical.
