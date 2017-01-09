From: "DerTim1" <DerTim1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Modular OpenLDAP
Date: Mon, 09 Jan 2017 12:32:50 +0000
Message-ID: <21764.rc95147163@nixpkgs.nixlore.dev>
In-Reply-To: <21764.patch.43805ec49051@nixpkgs.nixlore.dev>
References: <21764@nixpkgs.nixlore.dev> <21764.patch.43805ec49051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21764#discussion_r95147163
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

Put backends to modular load (default: yes) is problematic. If you load a module (e.g. back_hdb), you have to specify the path of modules-dir. This path is in a nix-store.
If we need this configure option, we have to add something like this
`ln -s /nix/store/hv58j5qilznnc3arjgdzymkq58cxn9wc-openldap-2.4.44/libexec/openldap /usr/lib/ldap`
to the openldap-service of NixOS. Then we can use a static path to load modules in config-files (slapd.conf) or with config-dir (slap.d).
But I think `/usr/lib/ldap` (default) isn't a good idea. Maybe `/var/db/openldap/modules` is a better choise
