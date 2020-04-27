From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pop-gtk-theme: 2020-02-10 -> 2020-03-18 (gnome 3.36)
Date: Mon, 27 Apr 2020 13:50:35 +0000
Message-ID: <82891.rc415829545@nixpkgs.nixlore.dev>
In-Reply-To: <82891.patch.a8cfc04e41b6@nixpkgs.nixlore.dev>
References: <82891@nixpkgs.nixlore.dev> <82891.patch.a8cfc04e41b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82891#discussion_r415829545
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/pop-gtk/default.nix b/pkgs/data/themes/pop-gtk/default.nix
> @@ -41,9 +43,16 @@ stdenv.mkDerivation rec {
> [...]
> +    for file in $(find -name \*.py); do
> +      substituteInPlace "$file" \
> +        --replace "/usr/bin/env python3" \
> +                  "${python3}/bin/python3"
> +    done
> +    for file in $(find -name install-\*.sh); do
> +      patchShebangs "$file"
> +    done

You can replace this by `patchShebangs .`, which  fixes all the shell scripts and python scripts at once. That is ok because all of these scripts are used only at build time.
