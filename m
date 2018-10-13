From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Sat, 13 Oct 2018 10:12:34 +0000
Message-ID: <47600.rc224955943@nixpkgs.nixlore.dev>
In-Reply-To: <47600.rc224856863@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev> <47600.rc224856863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r224955943
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/rst.nix b/pkgs/applications/misc/hugo/rst.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, hugo, python3, which }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hugoWithRST";

It could be made a build option of hugo or a wrapper like weechat, but I would not clutter all-packages.nix with all possible dependency combinations.
