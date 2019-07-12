From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 16:16:43 +0000
Message-ID: <64627.rc303053267@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc302539468@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc302539468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303053267
X-GitHub-Login: offlinehacker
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

Ahh nevermind, I can see that you patched spice-gtk directly, so should we remove these additional dependencies also in `virt-viewer`?
