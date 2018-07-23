From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Mon, 23 Jul 2018 23:55:30 +0000
Message-ID: <44037.rc204588169@nixpkgs.nixlore.dev>
In-Reply-To: <44037.rc204584111@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev> <44037.rc204584111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#discussion_r204588169
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -76,6 +76,13 @@ in stdenv.mkDerivation rec {
>        url = https://bugzilla.gnome.org/attachment.cgi?id=372953;
>        sha256 = "1crjplyiiipkhjjlifrv6hhvxinlcxd6irp9ijbc7jij31g44i0a";
>      })
> +    (fetchpatch {
> +      # https://gitlab.gnome.org/GNOME/network-manager-applet/issues/12
> +      # should be fixed in 1.13.0

updated the comment.
