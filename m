From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Thu, 03 May 2018 06:40:35 +0000
Message-ID: <37012.rc185706675@nixpkgs.nixlore.dev>
In-Reply-To: <37012.rc185701414@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev> <37012.rc185701414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#discussion_r185706675
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libiconv/setup-hook.sh b/pkgs/development/libraries/libiconv/setup-hook.sh
> @@ -0,0 +1,7 @@
> +# libiconv must be listed in load flags on non-Glibc
> +# it doesn't hurt to have it in Glibc either though
> +iconvLdflags() {
> +    export NIX_LDFLAGS="$NIX_LDFLAGS -liconv"

Yeah that's probably packages propagating libiconv incorrectly. There are quite a few that do this still & probably need to be fixed. I think that's where the duplicates are coming from.

https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=propagatedbuildinputs+libiconv&type=
