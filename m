From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Mon, 30 Sep 2019 00:29:35 +0000
Message-ID: <69834.rc329379809@nixpkgs.nixlore.dev>
In-Reply-To: <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev> <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#discussion_r329379809
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  uuid = "drop-down-terminal@gs-extensions.zzrough.org";
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix_vte_and_gjs_on_extension.patch;
> +      vte = vte;

You can also do
```
inherit vte;
```

which is the same as `vte = vte;`
