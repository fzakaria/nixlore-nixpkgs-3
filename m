From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emoji Fonts Crash st
Date: Thu, 19 Sep 2019 15:58:19 +0000
Message-ID: <69073.c533197344@nixpkgs.nixlore.dev>
In-Reply-To: <69073@nixpkgs.nixlore.dev>
References: <69073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69073#issuecomment-533197344
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Emoji fonts aren't going to be removed from the defaults because one application crashes trying to load them.

What you can instead do is just disable including default fonts
```
fonts.enableDefaultFonts = false;
```

and probably add the following fonts because they won't be included anymore
```
fonts.fonts = [ 
   pkgs.xorg.fontbhlucidatypewriter100dpi
   pkgs.xorg.fontbhlucidatypewriter75dpi
   pkgs.dejavu_fonts
   pkgs.freefont_ttf
   pkgs.gyre-fonts # TrueType substitutes for standard PostScript fonts
   pkgs.liberation_ttf
   pkgs.xorg.fontbh100dpi
   pkgs.xorg.fontmiscmisc
   pkgs.xorg.fontcursormisc
   pkgs.unifont
];
```
