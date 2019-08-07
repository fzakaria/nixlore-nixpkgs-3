From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update noweb (and icon-lang)
Date: Wed, 07 Aug 2019 20:13:26 +0000
Message-ID: <53734.rc311742535@nixpkgs.nixlore.dev>
In-Reply-To: <53734.rc311502589@nixpkgs.nixlore.dev>
References: <53734@nixpkgs.nixlore.dev> <53734.rc311502589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53734#discussion_r311742535
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/literate-programming/noweb/default.nix b/pkgs/development/tools/literate-programming/noweb/default.nix
> @@ -1,29 +1,74 @@
> [...]
> +
> +let noweb = stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";
> +  version = "2.12";
> +  pname = "noweb";
> +  tlType = "run";
> +
> +  src = fetchFromGitHub {

This seems plausible to me. The original URL identifies a user `nr` at Harvard. That user doesn't seem to exist anymore, but it seems clear this was one "Norman Ramsey". Today there is a Norman Ramsey at Tufts, whose Tufts website identifies himself as the creator of noweb. That actually links to https://www.cs.tufts.edu/~nr/noweb/index.html, and unfortunately I can't find any link to github.com/nrnrnr on his Tufts site, but it certainly seems like that's his GitHub account. If you want to confirm it you could email him at nr@cs.tufts.edu.

That said, AUR [cites github.com/nrnrnr](https://aur.archlinux.org/packages/noweb) as the upstream for its noweb package.
