From: "joncfoo" <joncfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK themes and icons can be selected, but not loading.
Date: Tue, 26 Sep 2017 20:36:39 +0000
Message-ID: <13537.c332327760@nixpkgs.nixlore.dev>
In-Reply-To: <13537@nixpkgs.nixlore.dev>
References: <13537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13537#issuecomment-332327760
X-GitHub-Login: joncfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tl;dr: add the following to your nixos config, logout+login

```
# Use librsvg's gdk-pixbuf loader cache file as it enables gdk-pixbuf to load SVG files (important for icons)
environment.sessionVariables = {
  GDK_PIXBUF_MODULE_FILE = "$(echo ${pkgs.librsvg.out}/lib/gdk-pixbuf-2.0/*/loaders.cache)";
};
```

1. I tried using `elementary-icon-theme` and ran into the icons being blank
2. Next I tried `numix-icon-theme` and had the same issue - blank icons
3. Then I tried `arc-icon-theme` and it worked!
4. scratched my head and figured out `elementary-icon-theme` and `numix-icon-theme` are SVG whereas `arc-icon-theme` uses PNGs
    - 💡 ah-hah that's the difference
5. little bit of research told me that `gdk-pixbuf` is used to load icons in GTK
    - researched svg support for `gdk-pixbuf`
    - found out that svg support is provided by `librsvg`
7. inspected the `librsvg` nix package and noticed a line about: `The loaders.cache can be used by setting `GDK_PIXBUF_MODULE_FILE` to point to this file in a wrapper.`
8. searched issues for GDK_PIXBUF_MODULE_FILE and found https://github.com/NixOS/nixpkgs/issues/16268#issuecomment-226964988
9. made changes and icons worked 👍 

Hope this helps!

----
BTW I used the xfce settings to change icon sets - not lxappearance
