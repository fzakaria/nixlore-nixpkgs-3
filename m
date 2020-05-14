From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix expectation of MKLROOT being set in pkg-config files
Date: Thu, 14 May 2020 17:15:44 +0000
Message-ID: <87789.rc425302501@nixpkgs.nixlore.dev>
In-Reply-To: <87789.patch.e88673aa27de@nixpkgs.nixlore.dev>
References: <87789@nixpkgs.nixlore.dev> <87789.patch.e88673aa27de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87789#discussion_r425302501
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
> @@ -1,4 +1,11 @@
> -{ stdenvNoCC, fetchurl, rpmextract, undmg, darwin, enableStatic ? false }:
> +{ stdenvNoCC
> +, fetchurl
> +, pkgconfig
> +, rpmextract
> +, undmg
> +, darwin
> +, enableStatic ? false }:

```suggestion
, enableStatic ? false
}:
```
Nitpick, the formatters usually put the opening `}:` on its own line, so this can all be sorted and new elements added with a 1-line diff.
