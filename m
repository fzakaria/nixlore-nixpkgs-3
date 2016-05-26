From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fonts.enableFontDir` doesn't produce a fonts directory
Date: Thu, 26 May 2016 13:03:30 +0000
Message-ID: <15194.c221864371@nixpkgs.nixlore.dev>
In-Reply-To: <15194@nixpkgs.nixlore.dev>
References: <15194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15194#issuecomment-221864371
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in configuration.nix:

``` nix
{
  fonts = {
    enableFontDir = true;
    enableFontConfig = true;
    enableGhostscriptFonts = true;
    fonts = with pkgs; [
      fira
      fira-code
      fira-mono
      cantarell_fonts
      corefonts # Microsoft free fonts
      dejavu_fonts
      gentium
      inconsolata
      noto-fonts
      opensans-ttf
      freefont_ttf
      liberation_ttf
      xorg.fontmiscmisc
      ubuntu_font_family
      dejavu_fonts
    ];
  };
}
```

and no directory.
