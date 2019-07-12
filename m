From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 16:14:19 +0000
Message-ID: <64627.rc303052506@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc302539468@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc302539468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303052506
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

Isn't this only required if spice is enabled? I thin it ahould the same as here, at least applying that change worked for me: https://github.com/NixOS/nixpkgs/blob/7e71cd829290b5a5521f7feef8c0c55d3eb087f0/pkgs/applications/virtualization/virt-viewer/default.nix#L31
