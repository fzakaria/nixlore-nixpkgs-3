From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP gnomeExtensions.text-translator: init at unstable-2020-02-25
Date: Sun, 15 Mar 2020 18:59:19 +0000
Message-ID: <81079.rc392701976@nixpkgs.nixlore.dev>
In-Reply-To: <81079.rc392694146@nixpkgs.nixlore.dev>
References: <81079@nixpkgs.nixlore.dev> <81079.rc392694146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81079#discussion_r392701976
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/text-translator/default.nix b/pkgs/desktops/gnome-3/extensions/text-translator/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-trans.patch;
> +      trans = "${translate-shell}/bin/trans";
> +    })
> +  ];
> +
> +  nativeBuildInputs = with pkgs; [

Searching the source code, it only seems to use `Clutter`, not `ClutterGst` or `GtkClutter`, so the README is probably incorrect. And `Clutter` is provided by Mutter, so it is already available to GNOME Shell. That might explain why you do not need to add it explicitly.
