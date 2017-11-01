From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Math classes 1.0.7
Date: Wed, 01 Nov 2017 00:51:22 +0000
Message-ID: <30934.rc148162979@nixpkgs.nixlore.dev>
In-Reply-To: <30934.rc148107771@nixpkgs.nixlore.dev>
References: <30934@nixpkgs.nixlore.dev> <30934.rc148107771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30934#discussion_r148162979
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +stdenv.mkDerivation rec {
> +
> +  name = "coq${coq.coq-version}-bignums";
> +
> +  src = fetchFromGitHub {
> +    owner = "coq";
> +    repo = "bignums";
> +    inherit rev sha256;

Ah, I see. The indentation is a little strange, it doesn't make it clear that the `mkDerivation` is a sub-expression of the if-else clause. Not a huge deal, though.
