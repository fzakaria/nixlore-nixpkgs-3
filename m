From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 20:09:10 +0000
Message-ID: <79416.rc376811402@nixpkgs.nixlore.dev>
In-Reply-To: <79416.patch.ea06e0055e94@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev> <79416.patch.ea06e0055e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#discussion_r376811402
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib-testing/default.nix b/pkgs/development/libraries/glib-testing/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +, docbook-xsl-nons
> +, docbook_xml_dtd_43
> +, glib
> +, nixosTests
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "libglib-testing";

so with this `pname` will not equal the attribute name `glib-testing`.
Can we use `glib-testing` and not reuse it in `repo = pname;` below?
