From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: Also install dunstify
Date: Tue, 26 Jun 2018 03:57:49 +0000
Message-ID: <42579.rc198006689@nixpkgs.nixlore.dev>
In-Reply-To: <42579.patch.599fe53255f7@nixpkgs.nixlore.dev>
References: <42579@nixpkgs.nixlore.dev> <42579.patch.599fe53255f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42579#discussion_r198006689
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dunst/default.nix b/pkgs/applications/misc/dunst/default.nix
> @@ -31,7 +31,10 @@ stdenv.mkDerivation rec {
>      "SERVICEDIR_SYSTEMD=$(out)/lib/systemd/user"
>    ];
>  
> +  buildFlags = [ "dunstify" ];
> +
>    postInstall = ''
> +    install -Dm755 dunstify $out/bin

This binary should also be wrapped with `GDK_PIXBUF_MODULE_FILE`, no?
