From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 12:32:44 +0000
Message-ID: <56046.rc258018656@nixpkgs.nixlore.dev>
In-Reply-To: <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.patch.c2a1d01a4b4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258018656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, meson, ninja, pkgconfig, fetchFromGitLab,
> +  python3, umockdev, gobject-introspection,
> +  git, asciidoc, libxml2, libxslt, docbook_xml_dtd_45, docbook_xsl,
> +  glib, systemd, polkit
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "bolt-${version}";

It is now possible to use

```suggestion
  pname = "bolt";
```

Like in python packages.
