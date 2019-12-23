From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cipher: 2.0.0 -> 2.5.0
Date: Mon, 23 Dec 2019 17:55:57 +0000
Message-ID: <76239.rc360960622@nixpkgs.nixlore.dev>
In-Reply-To: <76239.patch.25fb2b68a912@nixpkgs.nixlore.dev>
References: <76239@nixpkgs.nixlore.dev> <76239.patch.25fb2b68a912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76239#discussion_r360960622
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cipher/default.nix b/pkgs/applications/misc/cipher/default.nix
> @@ -42,10 +41,10 @@ stdenv.mkDerivation rec {
> [...]
>  
>    postPatch = ''
> -  	substituteInPlace data/com.github.arshubham.cipher.desktop.in \
> -  		--replace xdg-open ${xdg_utils}/bin/xdg-open
> -    chmod +x post_install.py
> -    patchShebangs post_install.py
> +    substituteInPlace data/com.github.arshubham.cipher.desktop.in \
> +                    --replace "gio" "${glib.bin}/bin/gio"

Think the indentation here is a bit deep, can we use two spaces? Otherwise LGTM.
