From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 10:52:42 +0000
Message-ID: <43133.rc200809288@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200809288
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> +{ stdenv, fetchFromGitLab, pkgconfig, meson, ninja, glib, glib-networking, sqlite, gobjectIntrospection, vala_0_34 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "gsignond";
> +  version = "1.0.7";
> +
> +  name = "${pname}-${version}";
> +

Adding `outputs = [ "out" "lib" "dev" "devdoc" ];` should make the package lighter.
