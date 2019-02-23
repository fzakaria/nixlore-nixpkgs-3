From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: add patch for upstream issue #270
Date: Sat, 23 Feb 2019 08:38:39 +0000
Message-ID: <56229.rc259571475@nixpkgs.nixlore.dev>
In-Reply-To: <56229.rc259571274@nixpkgs.nixlore.dev>
References: <56229@nixpkgs.nixlore.dev> <56229.rc259571274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56229#discussion_r259571475
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -16,6 +16,13 @@ stdenv.mkDerivation rec {
>      updateScript = gnome3.updateScript { packageName = "mutter"; attrPath = "gnome3.mutter"; };
>    };
>  
> +  patches = [
> +    (fetchpatch {

Usually just a link to the issue should be fine.

You may also mention briefly
> Fixes direction of the desktop switching animation when using workspace grid extension with desktops arranged horizontally.
