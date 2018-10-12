From: "shreyanshk" <shreyanshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: helpers/content.go: call rst2html directly to render content
Date: Fri, 12 Oct 2018 17:21:55 +0000
Message-ID: <47600.rc224859113@nixpkgs.nixlore.dev>
In-Reply-To: <47600.rc224856863@nixpkgs.nixlore.dev>
References: <47600@nixpkgs.nixlore.dev> <47600.rc224856863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47600#discussion_r224859113
X-GitHub-Login: shreyanshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hugo/rst.nix b/pkgs/applications/misc/hugo/rst.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, hugo, python3, which }:
> +
> +stdenv.mkDerivation rec {
> +  name = "hugoWithRST";

I tried. Installing both packages doesn't work. Hugo is able to find docutils but not pygments.
What I did was:
```
nix-env -iA nixpkgs.hugo
nix-env -iA nixpkgs.python36Packages.docutils
nix-env -iA nixpkgs.python36Packages.pygments
```
But, that resulted in hugo reporting that it couldn't find pygments.

It looks like docutils needs pygments and it is unable to find it even if both are installed (but separately) because pygments is not on docutils's PATH (or PYTHONPATH).

Additionally, sure shell.nix works but then shell customization are lost. So, I added it.
