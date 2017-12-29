From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastpbkdf2: init at version 1.0.0
Date: Fri, 29 Dec 2017 03:41:24 +0000
Message-ID: <33155.rc159022611@nixpkgs.nixlore.dev>
In-Reply-To: <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
References: <33155@nixpkgs.nixlore.dev> <33155.patch.2ec2408bef89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33155#discussion_r159022611
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastpbkdf2/default.nix b/pkgs/development/libraries/fastpbkdf2/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchurl, openssl }:
> +
> +stdenv.mkDerivation {
> +  name = "fastpbkdf2-1.0.0";
> +  
> +  src = fetchurl {
> +    url = https://github.com/ctz/fastpbkdf2/archive/v1.0.0.tar.gz;

This seems to be ref archive, these are not deterministic (because compression is not deterministic). Hash will change after a while. Use `fetchFromGitHub` instead.
