From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling freetype inside fonts makes everything go into infinite loop somewhere.
Date: Sun, 10 Aug 2014 09:24:16 +0000
Message-ID: <3515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3515
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I uncomment the `freetype` font in this block:

```
  fonts = {
    enableFontConfig = true;
    enableFontDir = true;
    enableGhostscriptFonts = true;
    fonts = with pkgs; [
      corefonts
      dejavu_fonts
      # freetype # causes applications to grind CPU at start without
      # actually starting them
      inconsolata
      source-han-sans-japanese
      source-han-sans-korean
      source-han-sans-simplified-chinese
      source-han-sans-traditional-chinese
      ubuntu_font_family
    ];
  };
```

then `nixos-rebuild switch` and try to start up an application, it will not start. It will instead show up on the process list as using up my CPU, in full if it can. I confirmed this behaviour with `dwb` and `rxvt_unicode` but I'm sure anything loading fonts will do. Considering it occurs with two distinct applications, the problem seems to lie in font itself. While `freetype` itself should go inside systemPackages, it doesn't seems like it should spin up and do nothing if the user makes a mistake and puts it in fonts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3515
