From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Modular OpenLDAP
Date: Mon, 09 Jan 2017 13:00:01 +0000
Message-ID: <21764.rc95150384@nixpkgs.nixlore.dev>
In-Reply-To: <21764.rc95147163@nixpkgs.nixlore.dev>
References: <21764@nixpkgs.nixlore.dev> <21764.rc95147163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21764#discussion_r95150384
X-GitHub-Login: DerTim1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openldap/default.nix b/pkgs/development/libraries/openldap/default.nix
> @@ -16,9 +16,14 @@ stdenv.mkDerivation rec {
> [...]
>    configureFlags =
> -    [ "--enable-overlays"
> +    [
>        "--disable-dependency-tracking"   # speeds up one-time build
> +      "--disable-ndb"
> +      "--disable-perl"
> +      "--disable-sql"
> +      "--enable-backends=mod"

Ok, I will retry with a different slap.d-configuration.
Be right back...
