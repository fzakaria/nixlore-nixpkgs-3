From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 01:41:11 +0000
Message-ID: <44037.rc204601734@nixpkgs.nixlore.dev>
In-Reply-To: <44037.rc204596779@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev> <44037.rc204596779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#discussion_r204601734
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/applet.nix b/pkgs/tools/networking/network-manager/applet.nix
> @@ -20,8 +20,18 @@ in stdenv.mkDerivation rec {
> [...]
> +      # should be fixed in 1.8.15
> +      name = "show-import-file-chooser.patch";
> +      url = https://gitlab.gnome.org/GNOME/network-manager-applet/merge_requests/15.patch;
> +      sha256 = "11913cin514jgg9qg9iz8isyj5jhj6393b7a56hqc6gprbkyszwq";
> +    })
>    ];
>  
> +  # remove again if #11 is merged

explicitly linked https://gitlab.gnome.org/GNOME/network-manager-applet/merge_requests/15 now.
