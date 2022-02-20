From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox-wayland: warnings, quirks
Date: Sun, 20 Feb 2022 20:08:58 +0000
Message-ID: <66093.c1046311312@nixpkgs.nixlore.dev>
In-Reply-To: <66093@nixpkgs.nixlore.dev>
References: <66093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66093#issuecomment-1046311312
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody else encounters this, I was able to solve it by installing the `adwaita-icon-theme` derivation.  Having it in your profile (~/.nix-profile/share/icons) fixes the bug.

Unfortunately that derivation drags in all of gnome.  If you want the hand icon without gnome, add this to your `overlays.nix`

```
  (final: prev: { adwaita-icon-theme-without-gnome = prev.gnome.adwaita-icon-theme.overrideAttrs (oldAttrs: { passthru = null; }); })
  (final: prev: { adwaita-icon-theme-without-gnome = prev.gnome.adwaita-icon-theme.override      { gnome = null; gtk3 = null; }; })
```

and then `nix-env -iA adwaita-icon-theme-without-gnome`
