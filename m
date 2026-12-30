From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprcap: init at 1.5.1
Date: Wed, 30 Dec 2026 13:53:40 +0000
Message-ID: <508733.rc5098787949@nixpkgs.nixlore.dev>
In-Reply-To: <508733.rc3237360370@nixpkgs.nixlore.dev>
References: <508733@nixpkgs.nixlore.dev> <508733.rc3237360370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508733#discussion_r5098787949
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprcap/package.nix b/pkgs/by-name/hy/hyprcap/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +  ++ lib.optionals with-clipboard [ wl-clipboard ]
> +  ++ lib.optionals with-hyprpicker [ hyprpicker ]
> +  ++ lib.optionals with-libnotify [ libnotify ];
> +
> +  postPatch = ''
> +    substituteInPlace hyprcap \
> +      --replace-fail 'readonly VERSION="DEV"' 'readonly VERSION="${finalAttrs.version}"' \
> +      --replace-fail 'readonly DMENU_COMMAND="fuzzel -d"' 'readonly DMENU_COMMAND="${menucmd.${menu.pname}}"'

SuperSarndro2000 probably meant `lib.getExe` (or `lib.getExe'`, as appropriate)?

That would give the full path to the executable, eg. `/nix/store/blabla/bin/dmenu`. At that point your `menucmd` could become something like

```nix
menuArgs = {
  rofi = "-dmenu";
  fuzzel = "-d";
  wofi = "--dmenu";
  walker = "--dmenu";
};
```

and the `--replace-fail` could become (take this as pseudocode - I didnt' even check the syntax)

```nix
postPatch =
let
  cmd = "${lib.getExe memu} ${menuArgs.${menu.pname} or ""}"; 
in ''
...blabla...
  --replace-fail 'readonly DMENU_COMMAND="fuzzel -d"' 'readonly DMENU_COMMAND="${cmd}"'
''
```

This would allow to use other packages as `menu` too (btw: it should probably be renamed to `menuPkg`), albeit only the ones whose executable is the package's main program and doesn't need args...

Hoestly, instead of all this, it could be worth to ask upstream to make the command somehow configurable, for example via an environment variable (the default could still be hardcoded, so it would be 100% backwards-compatible). Or you could just fork it (you are the one who's gonna maintain this package anyways).
