From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Sun, 29 Sep 2019 15:54:22 +0000
Message-ID: <69834.rc329358978@nixpkgs.nixlore.dev>
In-Reply-To: <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev> <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#discussion_r329358978
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/fix_gjs.patch
> @@ -0,0 +1,20 @@
> +--- a/drop-down-terminal@gs-extensions.zzrough.org/extension.js
> ++++ b/drop-down-terminal@gs-extensions.zzrough.org/extension.js
> +@@ -15,6 +15,8 @@
> +
> + // Author: Stéphane Démurget <stephane.demurget@free.fr>
> +
> ++imports.gi.GIRepository.Repository.prepend_search_path('@vte@/lib/lib/girepository-1.0')

Opps, made a typo here, should only be one `lib`.
