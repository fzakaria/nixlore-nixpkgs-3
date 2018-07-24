From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 01:43:12 +0000
Message-ID: <44037.rc204601977@nixpkgs.nixlore.dev>
In-Reply-To: <44037.rc204598222@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev> <44037.rc204598222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#discussion_r204601977
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet.nix b/pkgs/tools/networking/network-manager/applet.nix
> @@ -20,8 +20,18 @@ in stdenv.mkDerivation rec {
>        url = https://gitlab.gnome.org/GNOME/network-manager-applet/merge_requests/12.patch;
>        sha256 = "0q5qbjpbrfvhqsprnwjwz4c42nly59cgnbn41w2zlxvqf29gjvwk";
>      })
> +    (fetchpatch {
> +      # https://gitlab.gnome.org/GNOME/network-manager-applet/issues/11
> +      # should be fixed in 1.8.15
> +      name = "show-import-file-chooser.patch";
> +      url = https://gitlab.gnome.org/GNOME/network-manager-applet/merge_requests/15.patch;

I added all three commits separately, as the bluetooth one also shouldn't hurt and is included in the upstream MR.
