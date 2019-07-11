From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Thu, 11 Jul 2019 13:44:08 +0000
Message-ID: <64627.rc302550123@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc302539468@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc302539468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r302550123
X-GitHub-Login: aske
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

When SpiceGtkClient is loaded via GI it also needs GStreamer and cannot find it because needed paths are not in `GI_TYPELIB_PATH`. I was able to see the cause only after patching `virtManager/details/viewer.py` to show all exceptions.
