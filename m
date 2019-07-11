From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Thu, 11 Jul 2019 13:22:42 +0000
Message-ID: <64627.rc302539468@nixpkgs.nixlore.dev>
In-Reply-To: <64627.patch.2f583129e2d9@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.patch.2f583129e2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r302539468
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/spice-gtk/default.nix b/pkgs/development/libraries/spice-gtk/default.nix
> @@ -87,10 +87,13 @@ stdenv.mkDerivation rec {
>      vala
>    ];
>  
> +  propagatedBuildInputs = [
> +    gst_all_1.gst-plugins-base

I don't see a reason why this needed to be propagated. Perchance explain?
