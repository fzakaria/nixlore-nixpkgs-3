From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix on gentoo: uim and gtk+
Date: Sun, 17 Dec 2017 17:16:26 +0000
Message-ID: <32491.c352270710@nixpkgs.nixlore.dev>
In-Reply-To: <32491@nixpkgs.nixlore.dev>
References: <32491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32491#issuecomment-352270710
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Woah, that works! Thanks, @orivej! It turns out it was me being an idiot, after all.

For posterity,

```nix
{
  packageOverrides = pkgs: with pkgs; {
    myPackages = buildEnv {
      name = "my-packages";
      paths = [
        uim
        /* other packages... */
      ];
      postBuild = ''
      mkdir -p $out/etc/gtk-2.0/
      GTK_PATH=${uim}/lib/gtk-2.0/ ${gnome2.gtk.dev}/bin/gtk-query-immodules-2.0 > $out/etc/gtk-2.0/immodules.cache

      mkdir -p $out/etc/gtk-3.0/
      GTK_PATH=${uim}/lib/gtk-3.0/ ${gnome3.gtk.dev}/bin/gtk-query-immodules-3.0 > $out/etc/gtk-3.0/immodules.cache
      '';
    };
  };
}
```
Note, I assume both `gnome2.gtk` and `gnome3.gtk` are pulled in as dependencies by something. I have no idea what happens if they aren't.
