From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: 3.0 -> 3.2
Date: Thu, 11 Oct 2018 19:26:22 +0000
Message-ID: <48180.rc224574986@nixpkgs.nixlore.dev>
In-Reply-To: <48180.rc224433073@nixpkgs.nixlore.dev>
References: <48180@nixpkgs.nixlore.dev> <48180.rc224433073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48180#discussion_r224574986
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/retdec/default.nix b/pkgs/development/tools/analysis/retdec/default.nix
> @@ -1,121 +1,220 @@
> [...]
> -  yara = fetchurl {
> -     url = "https://github.com/avast-tl/yara/archive/v1.0-retdec.zip";
> -     sha256 = "1bjrkgp1sgld2y7gvwrlrz5fs16521ink6xyq72v7yxj3vfa9gps";
> -  };
> -  openssl = fetchurl {
> -    url = "https://www.openssl.org/source/openssl-1.1.0f.tar.gz";
> -    sha256 = "0r97n4n552ns571diz54qsgarihrxvbn7kvyv8wjyfs9ybrldxqj";
> +    # extraPostFetch = "exit 2";

Good catch, I was trying to figure out if `fetchurl` and `fetchFromGitHub` support `extraPostFetch`.
