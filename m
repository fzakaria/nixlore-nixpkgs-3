From: "aske" <aske@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Fix virt-manager on non-gnome systems
Date: Fri, 12 Jul 2019 18:12:42 +0000
Message-ID: <64627.rc303093602@nixpkgs.nixlore.dev>
In-Reply-To: <64627.rc302539468@nixpkgs.nixlore.dev>
References: <64627@nixpkgs.nixlore.dev> <64627.rc302539468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64627#discussion_r303093602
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

Yeah, `gst-plugins-base` could be removed, though there's also `gst-plugins-good`.
I'll add a commit after checking if it is needed.
