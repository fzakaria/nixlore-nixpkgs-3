From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add and enable Bolt to support Thunderbolt 3 settings in GNOME
Date: Tue, 19 Feb 2019 15:00:04 +0000
Message-ID: <56046.rc258076974@nixpkgs.nixlore.dev>
In-Reply-To: <56046.rc258018818@nixpkgs.nixlore.dev>
References: <56046@nixpkgs.nixlore.dev> <56046.rc258018818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56046#discussion_r258076974
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bolt/default.nix b/pkgs/os-specific/linux/bolt/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    rev = "${version}";
> +    sha256 = "0xn2c31kcjh1j76gq1qrcxwjyjyqnsxygkfrvh3xk07qc92f99xd";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson ninja pkgconfig umockdev
> +    git asciidoc libxml2 libxslt docbook_xml_dtd_45 docbook_xsl
> +    (python3.withPackages

Right, and `LD_LIBRARY_PATH` makes the `LD_PRELOAD` fix unnecessary of course.

so this should do the trick:
```
  checkInputs = [
    umockdev dbus gobject-introspection
    (python3.withPackages
      (p: [ p.pygobject3 p.dbus-python p.python-dbusmock ]))
  ];
  doCheck = true;

  preCheck = ''
    export LD_LIBRARY_PATH=${umockdev.out}/lib/
  '';
```
