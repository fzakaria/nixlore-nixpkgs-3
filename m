From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 12:10:41 +0000
Message-ID: <9110.c127579588@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127579588
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deja Vu fonts first is correct, but the second entry in `fontconfig.defaultFonts.sansSerif` IPAPGothic doesn't appear in the match list.

As a test, I changed my `fontconfig` options as below:
```
  fonts = {
    fonts = [ 
      pkgs.ipafont
      pkgs.powerline-fonts
      pkgs.baekmuk-ttf
    ];

    fontconfig = { 
      defaultFonts = {
        monospace = [ 
          "IPAGothic"
        ];
        serif = [ 
          "IPAPMincho"
        ];
        sansSerif = [
          "IPAPGothic"
        ];
      };
    };
  };
```
The generated `/etc/fonts/2.11/conf.d/98-nixos.conf` is correct:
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
    <family>IPAPGothic</family>
  </prefer>
</alias>

  <alias>
  <family>serif</family>
  <prefer>
    <family>IPAPMincho</family>
  </prefer>
</alias>

  <alias>
  <family>monospace</family>
  <prefer>
    <family>IPAGothic</family>
  </prefer>
</alias>
</fontconfig>
```
But `fc-match` for sans-serif still match DejaVu and there is no IPAPGothic in the results:
```
> fc-match sans -s 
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
FreeMono.ttf: "FreeMono" "нормален"
FreeSerif.ttf: "FreeSerif" "нормален"
FuraMono-Regular Powerline.otf: "Fira Mono for Powerline" "Regular"
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
DejaVuSerif.ttf: "DejaVu Serif" "Book"
luximr.ttf: "Luxi Mono" "Regular"
Anonymice Powerline.ttf: "Anonymous Pro for Powerline" "Regular"
Ubuntu Mono derivative Powerline.ttf: "Ubuntu Mono derivative Powerline" "Regular"
DejaVuSerif-Italic.ttf: "DejaVu Serif" "Italic"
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
```
Detailed output:
```
> FC_DEBUG=1 fc-match sans -s
FC_DEBUG=1
Sort Pattern has 23 elts (size 32)
        family: "DejaVu Sans"(s) "Bitstream Vera Sans"(w) "DejaVu Sans"(w) "DejaVu Sans"(s) "Verdana"(w) "Liberation Sans"(s) "Arial"(w) "Liberation Sans"(w) "Liberation Sans"(w) "TeX Gyre Heros"(w) "Arimo"(w) "Albany AMT"(w) "Luxi Sans"(w
) "Nimbus Sans L"(w) "Liberation Sans"(s) "TeX Gyre Heros"(s) "Nimbus Sans L"(s) "Helvetica"(w) "TeX Gyre Heros"(w) "Nimbus Sans L"(w) "Droid Sans"(s) "Lucida Sans Unicode"(w) "BPG Glaho International"(w) "Luxi Sans"(s) "DejaVu Sans Conden
sed"(s) "Tahoma"(w) "Nachlieli"(w) "Lucida Sans Unicode"(w) "Yudit Unicode"(w) "Kerkis"(w) "ArmNet Helvetica"(w) "Artsounk"(w) "BPG UTF8 M"(w) "Waree"(w) "Loma"(w) "Garuda"(w) "Umpush"(w) "Saysettha Unicode"(w) "JG Lao Old Arial"(w) "GF Ze
men Unicode"(w) "Pigiarniq"(w) "B Davat"(w) "B Compset"(w) "Kacst-Qr"(w) "Urdu Nastaliq Unicode"(w) "Raghindi"(w) "Mukti Narrow"(w) "malayalam"(w) "Sampige"(w) "padmaa"(w) "Hapax Berbère"(w) "MS Gothic"(w) "UmePlus P Gothic"(w) "SimSun"(w)
 "PMingLiu"(w) "WenQuanYi Zen Hei"(w) "WenQuanYi Bitmap Song"(w) "AR PL ShanHeiSun Uni"(w) "AR PL New Sung"(w) "MgOpen Modata"(w) "VL Gothic"(w) "IPAMonaGothic"(w) "IPAGothic"(w) "Sazanami Gothic"(w) "Kochi Gothic"(w) "AR PL KaitiM GB"(w) 
"AR PL KaitiM Big5"(w) "AR PL ShanHeiSun Uni"(w) "AR PL SungtiL GB"(w) "AR PL Mingti2L Big5"(w) "ＭＳ ゴシック"(w) "ZYSong18030"(w) "TSCu_Paranar"(w) "NanumGothic"(w) "UnDotum"(w) "Baekmuk Dotum"(w) "Baekmuk Gulim"(w) "KacstQura"(w) "Lohit Benga "Lohit Gujarati"(w) "Lohit Hindi"(w) "Lohit Marathi"(w) "Lohit Maithili"(w) "Lohit Kashmiri"(w) "Lohit Konkani"(w) "Lohit Nepali"(w) "Lohit Sindhi"(w) "Lohit Punjabi"(w) "Lohit Tamil"(w) "Meera"(w) "Lohit Malayalam"(w) "Lohit Kannad
a"(w) "Lohit Telugu"(w) "Lohit Oriya"(w) "LKLUG"(w) "FreeSans"(w) "Arial Unicode MS"(w) "Arial Unicode"(w) "Code2000"(w) "Code2001"(w) "Noto Sans"(w) "Liberation Sans"(w) "DejaVu Sans"(w) "Nimbus Sans L"(w) "Noto Sans CJK JP"(w) "Noto Sans
 CJK TC"(w) "Noto Sans CJK KR"(w) "Noto Sans CJK SC"(w) "Noto Sans Cherokee"(w) "Noto Sans"(w) "DDC Uchen"(w) "TharLon"(w) "Noto Sans Myanmar"(w) "Faruma"(w) "Noto Sans Buginese"(w) "Noto Kufi Arabic"(w) "LKLUG"(w) "Noto Sans Sinhala"(w) "
Noto Sans Kannada"(w) "Noto Sans"(w) "Noto Sans Khmer"(w) "Noto Sans"(w) "Noto Sans Malayalam"(w) "Noto Sans"(w) "Lohit Devanagari"(w) "Lohit Nepali"(w) "Noto Sans Devanagari"(w) "Noto Sans"(w) "Noto Sans Hebrew"(w) "Noto Sans"(w) "Noto Sa
ns Bengali"(w) "Noto Sans"(w) "Noto Sans Lao"(w) "Noto Sans"(w) "Noto Sans Thai"(w) "Noto Sans"(w) "Noto Sans Telugu"(w) "Noto Sans"(w) "Noto Sans Gujarati"(w) "Noto Sans"(w) "Noto Sans Ethiopic"(w) "Noto Sans"(w) "Noto Sans Tamil"(w) "Not
o Sans"(w) "Noto Sans Georgian"(w) "Noto Sans"(w) "Noto Sans Brahmi"(w) "Noto Sans"(w) "Noto Sans Kaithi"(w) "Noto Sans"(w) "Noto Sans Vai"(w) "Noto Sans"(w) "Noto Sans Osmanya"(w) "Noto Sans"(w) "Lohit Odia"(w) "Estrangelo Edessa"(w) "Not
o Sans Syriac Estrangela"(w) "Noto Sans Syriac Eastern"(w) "Noto Sans Syriac Western"(w) "Euphemia UCAS"(w) "Noto Sans UI"(w) "Noto Sans"(w) "Droid Sans"(w) "IPAPGothic"(w) "sans-serif"(s) "Roya"(w) "Koodak"(w) "Terafik"(w) "Helvetica"(w) 
"Liberation Sans"(w) "Arial"(w) "Noto Serif"(w) "Droid Serif"(w) "IPAPMincho"(w) "serif"(w) "serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-se
rif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "serif"(w) "serif"(w) "serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-
serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans
-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "san
s-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "serif"(w) "sans-serif"(w) "serif"(w)
        familylang: "ja"(s) "en-us"(w)
        stylelang: "ja"(s) "en-us"(w)
        fullnamelang: "ja"(s) "en-us"(w)
        slant: 0(i)(s)
        weight: 80(i)(s)
        width: 100(i)(s)
        size: 12(f)(s)
        pixelsize: 12.5(f)(s)
        hintstyle: 3(i)(s)
        hinting: True(s)
        verticallayout: False(s)
        autohint: False(s)
        globaladvance: True(s)
        dpi: 75(f)(s)
        scale: 1(f)(s)
        lang: "ja"(w)
        fontversion: 2147483647(i)(s)
        embeddedbitmap: True(s)
        decorative: False(s)
        namelang: "ja"(s)
        prgname: "fc-match"(s)
        bitmap_monospace: False(w)

First font Pattern has 22 elts (size 22)
        family: "DejaVu Sans"(w)
...
```
