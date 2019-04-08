From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnotify: 0.7.7 -> 0.7.8
Date: Mon, 08 Apr 2019 10:13:31 +0000
Message-ID: <59074.rc272974697@nixpkgs.nixlore.dev>
In-Reply-To: <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
References: <59074@nixpkgs.nixlore.dev> <59074.patch.f1ad53b26790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59074#discussion_r272974697
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnotify/default.nix b/pkgs/development/libraries/libnotify/default.nix
> @@ -1,20 +1,18 @@
> [...]
> -    sha256 = "017wgq9n00hx39n0hm784zn18hl721hbaijda868cm96bcqwxd4w";
> +    url = "mirror://gnome/sources/libnotify/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1371csx0n92g60b5dmai4mmzdnx8081mc3kcgc6a0xipcq5rw839";
>    };
>  
> -  # disable tests as we don't need to depend on gtk+(2/3)
> -  configureFlags = [ "--disable-tests" ];
> +  mesonFlags = [ "-Dtests=false" "-Ddocbook_docs=disabled" "-Dgtk_doc=false" ];

For cleaner diff in the future

```suggestion
  mesonFlags = [
    # disable tests as we don't need to depend on gtk+(2/3)
    "-Dtests=false"
    "-Ddocbook_docs=disabled"
    "-Dgtk_doc=false"
  ];
```
