From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: fix gog integration
Date: Fri, 24 Apr 2020 13:06:37 +0000
Message-ID: <78439.rc414560771@nixpkgs.nixlore.dev>
In-Reply-To: <78439.patch.8f6882bb4cf0@nixpkgs.nixlore.dev>
References: <78439@nixpkgs.nixlore.dev> <78439.patch.8f6882bb4cf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78439#discussion_r414560771
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
> @@ -40,8 +40,9 @@ in buildPythonApplication rec {
>      sha256 = "1g093g0difnkjmnm91p20issdsxn9ri4c56zzddj5wfrbmhwdfag";
>    };
>  
> +  nativeBuildInputs = [ wrapGAppsHook ];
>    buildInputs = [
> -    wrapGAppsHook gobject-introspection gnome-desktop libnotify libgnome-keyring pango
> +    gobject-introspection glib-networking gnome-desktop libnotify libgnome-keyring pango
>      gdk-pixbuf atk webkitgtk

not sure if it's already being added, but we likely need to have gtk3 and glib for its setup-hook
