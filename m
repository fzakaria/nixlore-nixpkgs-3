From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:25:14 +0000
Message-ID: <48180.rc224574608@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224432751@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224432751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224574608
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> +, python3
> +, time
> +, upx
> +, ncurses
> +, libffi
> +, libxml2
> +, zlib
> +, withPEPatterns ? false

I also removed `fetchurl` and added `lib`. I agree that the style change isn't quite in scope for this change. I think (without having numbers on this) that the leading comma style is more common in nixpkgs and I followed a logic you laid out in another comment -- I'm basically changing most of the file anyways. (I really, really wish we just had a style guide)

If you like I can change it back, I don't feel very strongly either way. I just have a preference for one-line-per-dependency, which it already was before.
