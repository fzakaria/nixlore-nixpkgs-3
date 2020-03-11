From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs fonts broken
Date: Wed, 11 Mar 2020 08:23:06 +0000
Message-ID: <82306.c597502784@nixpkgs.nixlore.dev>
In-Reply-To: <82306@nixpkgs.nixlore.dev>
References: <82306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82306#issuecomment-597502784
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose this is related to Symbola font. I removed that because it had become nonfree. See: https://www.emacswiki.org/emacs/UnicodeFonts#toc5

This is my font config in `configuration.nix`:
```
    fonts.fontconfig.defaultFonts = {
      monospace = [ "JetBrains Mono" ];
      sansSerif = [ "Noto Sans" ];
      serif = [ "Noto Serif" ];
    };
```

I have at least the following fonts installed:
```
    fonts.fonts = with pkgs; [
      jetbrains-mono
      dejavu_fonts
      noto-fonts
      hack-font
    ];
```
