From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.night-theme-switcher: init at 2.1
Date: Sat, 02 Nov 2019 22:17:56 +0000
Message-ID: <72043.rc341827809@nixpkgs.nixlore.dev>
In-Reply-To: <72043.patch.0724efc30507@nixpkgs.nixlore.dev>
References: <72043@nixpkgs.nixlore.dev> <72043.patch.0724efc30507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72043#discussion_r341827809
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix b/pkgs/desktops/gnome-3/extensions/night-theme-switcher/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://git.romainvigier.fr/Romain/nightthemeswitcher-gnome-shell-extension";
> +    rev = "v${version}";
> +    sha256 = "1md44vmc83cp35riszhdvysnvl8pmkcpf5j6n4i2b3wwcjwxqwfy";
> +  };
> +
> +  makeFlags = [ "GSEXT_DIR_LOCAL=$(out)/share/gnome-shell/extensions" ];

```suggestion
  makeFlags = [ "GSEXT_DIR_LOCAL=${placeholder "out"}/share/gnome-shell/extensions" ];
```
