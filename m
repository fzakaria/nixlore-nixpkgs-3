From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gnome_vfs: openssl-1.1 patch
Date: Mon, 11 Nov 2019 20:33:42 +0000
Message-ID: <72986.rc344897578@nixpkgs.nixlore.dev>
In-Reply-To: <72986.patch.8ea52dfbdf59@nixpkgs.nixlore.dev>
References: <72986@nixpkgs.nixlore.dev> <72986.patch.8ea52dfbdf59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72986#discussion_r344897578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix b/pkgs/desktops/gnome-2/platform/gnome-vfs/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>  
>    propagatedBuildInputs = [ GConf glib ];
>  
> +  patches = [ ./gnome-vfs-2.24.4-openssl-1.1.patch ];

Could you use `fetchpatch` on https://bugs.gentoo.org/attachment.cgi?id=535944, instead of adding the patch in tree, and also add a comment explaining the issue and linking to https://bugs.gentoo.org/592540?
