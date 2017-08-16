From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome 3.24
Date: Wed, 16 Aug 2017 20:48:44 +0000
Message-ID: <28053.rc133562730@nixpkgs.nixlore.dev>
In-Reply-To: <28053.rc133549895@nixpkgs.nixlore.dev>
References: <28053@nixpkgs.nixlore.dev> <28053.rc133549895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28053#discussion_r133562730
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix b/pkgs/desktops/gnome-3/extensions/chrome-gnome-shell/default.nix
> @@ -7,24 +7,24 @@ name="chrome-gnome-shell";
> [...]
>      rm $out/etc/chromium/policies/managed/chrome-gnome-shell.json
>      wrapProgram $out/usr/bin/chrome-gnome-shell \
> -      --prefix PATH '"${dbus}/bin/dbus:$PATH"' \
> -      --prefix PATH '"${gnome3.gnome_shell}:$PATH"' \
> -      --prefix PYTHONPATH : "$PYTHONPATH" 
> +      --prefix PATH : '"${dbus}/bin/dbus:$PATH"' \
> +      --prefix PATH : '"${gnome3.gnome_shell}:$PATH"' \
> +      --prefix PYTHONPATH : "$PYTHONPATH"

Ah nice catch. I updated the paths to what I think makes more sense, but AFAICT `chrome-gnome-shell` doesn't work as advertised, even with the fixed paths.
