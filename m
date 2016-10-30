From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitterBootstrap3: init at 3.3.7
Date: Sun, 30 Oct 2016 18:11:41 +0000
Message-ID: <19852.rc85665457@nixpkgs.nixlore.dev>
In-Reply-To: <19852.rc85650328@nixpkgs.nixlore.dev>
References: <19852@nixpkgs.nixlore.dev> <19852.rc85650328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19852#discussion_r85665457
X-GitHub-Login: Profpatsch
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

Doesn’t work, is no release accessible from there.
