From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:27:38 +0000
Message-ID: <48180.rc224575425@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224433784@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224433784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224575425
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -    name = "retdec-${release}";
> -    rev = "refs/tags/v${release}";
> -    sha256 = "0cpc5lxg8qphdzl3gg9dx992ar35r8ik8wyysr91l2qvfhx93wks";
> -    fetchSubmodules = true;
> +    name = "retdec-${version}";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "0chky656lsddn20bnm3pmz6ix20y4a0y8swwr42hrhi01vkhmzrp";
> +    fetchSubmodules = true; # FIXME

retdec doesn't use submodules anymore (all replaces by cmake, hurray :roll_eyes:) and this was a reminder for me to test removing that line. I used to have a pre-commit hook that prevented me from committing FIXME's, but that must've been lost somewhere. I'll try to remove the line.
