From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bump libosinfo packages
Date: Wed, 21 Aug 2019 17:13:51 +0000
Message-ID: <67147.rc316300893@nixpkgs.nixlore.dev>
In-Reply-To: <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
References: <67147@nixpkgs.nixlore.dev> <67147.patch.038fbf017830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67147#discussion_r316300893
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosinfo/default.nix b/pkgs/development/libraries/libosinfo/default.nix
> @@ -1,42 +1,32 @@
> [...]
> -    pkgconfig vala intltool gobject-introspection gtk-doc docbook_xsl
> +    pkgconfig vala gettext gobject-introspection gtk-doc docbook_xsl
>    ];
>    buildInputs = [ glib libsoup libxml2 libxslt ];
>    checkInputs = [ check curl perl ];
>  
>    patches = [
>      ./osinfo-db-data-dir.patch

Could you change it to 

```nix
(substituteAll {
  src = ./osinfo-db-data-dir.patch;
  osinfo_db_data_dir = "${osinfo-db}/share";
})
```

so we could drop the `postPatch` section?

You will also need to lowercase `OSINFO_DB_DATA_DIR` in the patch file.
