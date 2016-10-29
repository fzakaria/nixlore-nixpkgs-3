From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitterBootstrap3: init at 3.3.7
Date: Sat, 29 Oct 2016 23:42:23 +0000
Message-ID: <19852.rc85650328@nixpkgs.nixlore.dev>
In-Reply-To: <19852.patch.5029ed86e52d@nixpkgs.nixlore.dev>
References: <19852@nixpkgs.nixlore.dev> <19852.patch.5029ed86e52d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19852#discussion_r85650328
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/twitter-bootstrap/v3.nix b/pkgs/development/web/twitter-bootstrap/v3.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "bootstrap-${version}";
> +  version = "3.3.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/twbs/bootstrap/releases/download/v${version}/bootstrap-${version}-dist.zip";

Replace this with `fetchFromGitHub` which doesn't break if the URL changes.
