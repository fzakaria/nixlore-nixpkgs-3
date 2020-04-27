From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop-gtk-theme: 2020-02-10 -> 2020-03-18 (gnome 3.36)
Date: Mon, 27 Apr 2020 14:03:23 +0000
Message-ID: <82891.rc415839905@nixpkgs.nixlore.dev>
In-Reply-To: <82891.patch.a8cfc04e41b6@nixpkgs.nixlore.dev>
References: <82891@nixpkgs.nixlore.dev> <82891.patch.a8cfc04e41b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82891#discussion_r415839905
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -41,9 +43,10 @@ stdenv.mkDerivation rec {
>    ];
>  
>    postPatch = ''
> +    patchShebangs .
> +
>      for file in $(find -name render-\*.sh); do
>        patchShebangs "$file"

This call `patchShebangs "$file"` can be removed too.
