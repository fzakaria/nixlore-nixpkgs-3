From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 02:13:46 +0000
Message-ID: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to set IPA proportional fonts for Japanese serif & sans-serif, but it seems that fonts set via `fonts.defaultFonts` are not matched by `fc-match`.

configuration.nix:
```
  fonts = {
    fonts = [
      pkgs.ipafont
      pkgs.powerline-fonts
      pkgs.baekmuk-ttf
    ];

    fontconfig.defaultFonts = {
      serif = [
        "DejaVu Serif"
        "IPAPMincho"
        "Baekmuk Batang"
      ];
      sansSerif = [
        "DejaVu Sans"
        "IPAPGothic"
        "Baekmuk Dotum"
      ];
      monospace = [
        "DejaVu Sans Mono for Powerline"
        "IPAGothic"
        "Baekmuk Dotum"
      ];
    };
  };
```
`/etc/fonts/conf.d/98-nixos.conf` & `/etc/fonts/2.11/conf.d/98-nixos.conf` are correctly generated:
```
<?xml version='1.0'?>
<!DOCTYPE fontconfig SYSTEM 'fonts.dtd'>
<fontconfig>

  <!-- Default rendering settings -->
  <match target="font">
    <edit mode="assign" name="hinting">
      <bool>true</bool>
    </edit>
    <edit mode="assign" name="autohint">
      <bool>true</bool>
    </edit>
    <edit mode="assign" name="hintstyle">
      <const>hintfull</const>
    </edit>
    <edit mode="assign" name="antialias">
      <bool>true</bool>
    </edit>
    <edit mode="assign" name="rgba">
      <const>rgb</const>
    </edit>
    <edit mode="assign" name="lcdfilter">
      <const>lcddefault</const>
    </edit>
  </match>

  <!-- Default fonts -->
  <alias>
  <family>sans-serif</family>
  <prefer>
    <family>DejaVu Sans</family>
<family>IPAPGothic</family>
<family>Baekmuk Dotum</family>
  </prefer>
</alias>

  <alias>
  <family>serif</family>
  <prefer>
    <family>DejaVu Serif</family>
<family>IPAPMincho</family>
<family>Baekmuk Batang</family>
  </prefer>
</alias>

  <alias>
  <family>monospace</family>
  <prefer>
    <family>DejaVu Sans Mono for Powerline</family>
<family>IPAGothic</family>
<family>Baekmuk Dotum</family>
  </prefer>
</alias>
</fontconfig>
```
but `fc-match` seems to ignore it:
```
> fc-cache -r

> fc-match sans-serif -s                                                                                   ~
DejaVuSans.ttf: "DejaVu Sans" "Book"
DejaVuSans-Bold.ttf: "DejaVu Sans" "Bold"
DejaVuSans-Oblique.ttf: "DejaVu Sans" "Oblique"
DejaVuSans-BoldOblique.ttf: "DejaVu Sans" "Bold Oblique"
LiberationSans-Regular.ttf: "Liberation Sans" "Regular"
luxisr.ttf: "Luxi Sans" "Regular"
ipag.ttf: "IPAゴシック" "Regular"
dotum.ttf: "Baekmuk Dotum" "Regular"
gulim.ttf: "Baekmuk Gulim" "Regular"
FreeSans.ttf: "FreeSans" "нормален"
DejaVuSerif.ttf: "DejaVu Serif" "Book"
DejaVuSerif-Bold.ttf: "DejaVu Serif" "Bold"
DejaVuSerif-Italic.ttf: "DejaVu Serif" "Italic"
DejaVuSerif-BoldItalic.ttf: "DejaVu Serif" "Bold Italic"
FreeMono.ttf: "FreeMono" "нормален"
FreeSerif.ttf: "FreeSerif" "нормален"
FuraMono-Regular Powerline.otf: "Fira Mono for Powerline" "Regular"
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
luximr.ttf: "Luxi Mono" "Regular"
Anonymice Powerline.ttf: "Anonymous Pro for Powerline" "Regular"
Ubuntu Mono derivative Powerline.ttf: "Ubuntu Mono derivative Powerline" "Regular"
LiberationSerif-Italic.ttf: "Liberation Serif" "Italic"
7x13-ISO8859-1.pcf.gz: "Fixed" "Regular"
7x13.pcf.gz: "Fixed" "Regular"
8x13.pcf.gz: "Fixed" "Regular"
12x13ja.pcf.gz: "Fixed" "ja"
6x12.pcf.gz: "Fixed" "SemiCondensed"
6x13.pcf.gz: "Fixed" "SemiCondensed"
9x15.pcf.gz: "Fixed" "Regular"
18x18ja.pcf.gz: "Fixed" "ja"
10x20.pcf.gz: "Fixed" "Regular"

> fc-match serif -s
DejaVuSerif.ttf: "DejaVu Serif" "Book"
DejaVuSerif-Bold.ttf: "DejaVu Serif" "Bold"
DejaVuSerif-Italic.ttf: "DejaVu Serif" "Italic"
DejaVuSerif-BoldItalic.ttf: "DejaVu Serif" "Bold Italic"
LiberationSerif-Regular.ttf: "Liberation Serif" "Regular"
LiberationSerif-Italic.ttf: "Liberation Serif" "Italic"
ipam.ttf: "IPA明朝" "Regular"
luxirr.ttf: "Luxi Serif" "Regular"
batang.ttf: "Baekmuk Batang" "Regular"
FreeSerif.ttf: "FreeSerif" "нормален"
DejaVuSans.ttf: "DejaVu Sans" "Book"
DejaVuSans-BoldOblique.ttf: "DejaVu Sans" "Bold Oblique"
FreeMono.ttf: "FreeMono" "нормален"
FreeSans.ttf: "FreeSans" "нормален"
FuraMono-Regular Powerline.otf: "Fira Mono for Powerline" "Regular"
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
luximr.ttf: "Luxi Mono" "Regular"
Anonymice Powerline.ttf: "Anonymous Pro for Powerline" "Regular"
Ubuntu Mono derivative Powerline.ttf: "Ubuntu Mono derivative Powerline" "Regular"
7x13-ISO8859-1.pcf.gz: "Fixed" "Regular"
7x13.pcf.gz: "Fixed" "Regular"
8x13.pcf.gz: "Fixed" "Regular"
12x13ja.pcf.gz: "Fixed" "ja"
6x12.pcf.gz: "Fixed" "SemiCondensed"
6x13.pcf.gz: "Fixed" "SemiCondensed"
9x15.pcf.gz: "Fixed" "Regular"
18x18ja.pcf.gz: "Fixed" "ja"
10x20.pcf.gz: "Fixed" "Regular"
```
- nixos-version: 15.07pre66213.9d5508d (Dingo)
- nix-channel: https://nixos.org/channels/nixos-unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9110
