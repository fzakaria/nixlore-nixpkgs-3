From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prettyping: init 1.0.1
Date: Mon, 03 Sep 2018 21:49:37 +0000
Message-ID: <46008.rc214757812@nixpkgs.nixlore.dev>
In-Reply-To: <46008.patch.81fbfc7b7179@nixpkgs.nixlore.dev>
References: <46008@nixpkgs.nixlore.dev> <46008.patch.81fbfc7b7179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46008#discussion_r214757812
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/prettyping/default.nix b/pkgs/tools/networking/prettyping/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "${program}-${version}";
> +  program = "prettyping";
> +  version = "1.0.1";
> +  src = fetchFromGitHub {
> +    owner = "denilsonsa";
> +    repo = program;
> +    rev = "e8d7538b8742b27cffe28e9dfe13d1d1a12288e3";

Since it's a tagged release, we prefer to use the tag here: `rev="v${version}";` , this makes updating easier
