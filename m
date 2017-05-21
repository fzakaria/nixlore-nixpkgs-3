From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Sun, 21 May 2017 19:55:42 +0000
Message-ID: <25976.rc117641068@nixpkgs.nixlore.dev>
In-Reply-To: <25976.rc117640587@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev> <25976.rc117640587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#discussion_r117641068
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8653,15 +8653,19 @@ with pkgs;
> [...]
> +  # just in case you want it regardless of platform.
> +  libiconv =
> +    if hostPlatform.libc == "glibc"
> +      then glibcIconv (if hostPlatform != buildPlatform
> +                       then libcCross
> +                       else stdenv.cc.libc)
> +    else if hostPlatform.isDarwin
> +      then darwin.libiconv

A very similar case to this is ```libintlOrEmpty``` where on glibc gettext/libintl is included but everywhere else it isn't. I really dislike the ```OrEmpty``` part, maybe we should give it the same treatment as this? See:

https://github.com/NixOS/nixpkgs/pull/25976/files/fbbab97b1c709f40172c255edc914d03efa6635a..a65c46dc79588ab6c601cd0a20ae59658a8f1104#diff-036410e9211b4336186fc613f7200b12L8680
