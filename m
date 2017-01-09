From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Modular OpenLDAP
Date: Mon, 09 Jan 2017 12:46:46 +0000
Message-ID: <21764.rc95148867@nixpkgs.nixlore.dev>
In-Reply-To: <21764.rc95147163@nixpkgs.nixlore.dev>
References: <21764@nixpkgs.nixlore.dev> <21764.rc95147163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21764#discussion_r95148867
X-GitHub-Login: ip1981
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

> have to specify the path of modules-dir

No you haven't. OpenLDAP modules are immediately available, because it knows its libdir (`$out/lib/...`)
