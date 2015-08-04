From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 09:58:57 +0000
Message-ID: <9110.c127552554@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127552554
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the advices, I tried to reboot but it didn't help.

The IPA Font is present and japanese characters are displayed fine so it shouldn't be related to #9027 .
The problem I face is that by default the non proportional IPA fonts are used (the versions without P), but I would like to use the proportional versions instead.

Match Debug:

```
> FC_DEBUG=1 fc-match sans -s
FC_DEBUG=1
Sort Pattern has 23 elts (size 32)
        family: "DejaVu Sans"(s) "Bitstream Vera Sans"(w) "DejaVu Sans"(w) "DejaVu Sans"(s) "Verdana"(w) "Liberation Sans"(s) "Arial"(w) "Liberation Sans"(w) "Liberation Sans"(w) "TeX Gyre Heros"(w) "Arimo"(w) "Albany AMT"(w) "Luxi Sans"(w) "Nimbus Sans L"(w) "Liberation Sans"(s) "TeX Gyre Heros"(s) "Nimbus Sans L"(s) "Helvetica"(w) "TeX Gyre Heros"(w) "Nimbus Sans L"(w) "Droid Sans"(s) "Lucida Sans Unicode"(w) "BPG Glaho International"(w) "Luxi Sans"(s) "DejaVu Sans Condensed"(s) "Tahoma"(w) "Nachlieli"(w) "Lucida Sans Unicode"(w) "Yudit Unicode"(w) "Kerkis"(w) "ArmNet Helvetica"(w) "Artsounk"(w) "BPG UTF8 M"(w) "Waree"(w) "Loma"(w) "Garuda"(w) "Umpush"(w) "Saysettha Unicode"(w) "JG Lao Old Arial"(w) "GF Zemen Unicode"(w) "Pigiarniq"(w) "B Davat"(w) "B Compset"(w) "Kacst-Qr"(w) "Urdu Nastaliq Unicode"(w) "Raghindi"(w) "Mukti Narrow"(w) "malayalam"(w) "Sampige"(w) "padmaa"(w) "Hapax Berbère"(w) "MS Gothic"(w) "UmePlus P Gothic"(w) "SimSun"(w) "PMingLiu"(w) "WenQuanYi Zen Hei"(w) "WenQuanYi Bitmap Song"(w) "AR PL ShanHeiSun Uni"(w) "AR PL New Sung"(w) "MgOpen Modata"(w) "VL Gothic"(w) "IPAMonaGothic"(w) "IPAGothic"(w) "Sazanami Gothic"(w) "Kochi Gothic"(w) "AR PL KaitiM GB"(w) "AR PL KaitiM Big5"(w) "AR PL ShanHeiSun Uni"(w) "AR PL SungtiL GB"(w) "AR PL Mingti2L Big5"(w) "ＭＳ ゴシック"(w) "ZYSong18030"(w) "TSCu_Paranar"(w) "NanumGothic"(w) "UnDotum"(w) "Baekmuk Dotum"(w) "Baekmuk Gulim"(w) "KacstQura"(w) "Lohit Bengali"(w) "Lohit Gujarati"(w) "Lohit Hindi"(w) "Lohit Marathi"(w) "Lohit Maithili"(w) "Lohit Kashmiri"(w) "Lohit Konkani"(w) "Lohit Nepali"(w) "Lohit Sindhi"(w) "Lohit Punjabi"(w) "Lohit Tamil"(w) "Meera"(w) "Lohit Malayalam"(w) "Lohit Kannada"(w) "Lohit Telugu"(w) "Lohit Oriya"(w) "LKLUG"(w) "FreeSans"(w) "Arial Unicode MS"(w) "Arial Unicode"(w) "Code2000"(w) "Code2001"(w) "Noto Sans"(w) "Liberation Sans"(w) "DejaVu Sans"(w) "Nimbus Sans L"(w) "Noto Sans CJK JP"(w) "Noto Sans CJK TC"(w) "Noto Sans CJK KR"(w) "Noto Sans CJK SC"(w) "Noto Sans Cherokee"(w) "Noto Sans"(w) "DDC Uchen"(w) "TharLon"(w) "Noto Sans Myanmar"(w) "Faruma"(w) "Noto Sans Buginese"(w) "Noto Kufi Arabic"(w) "LKLUG"(w) "Noto Sans Sinhala"(w) "Noto Sans Kannada"(w) "Noto Sans"(w) "Noto Sans Khmer"(w) "Noto Sans"(w) "Noto Sans Malayalam"(w) "Noto Sans"(w) "Lohit Devanagari"(w) "Lohit Nepali"(w) "Noto Sans Devanagari"(w) "Noto Sans"(w) "Noto Sans Hebrew"(w) "Noto Sans"(w) "Noto Sans Bengali"(w) "Noto Sans"(w) "Noto Sans Lao"(w) "Noto Sans"(w) "Noto Sans Thai"(w) "Noto Sans"(w) "Noto Sans Telugu"(w) "Noto Sans"(w) "Noto Sans Gujarati"(w) "Noto Sans"(w) "Noto Sans Ethiopic"(w) "Noto Sans"(w) "Noto Sans Tamil"(w) "Noto Sans"(w) "Noto Sans Georgian"(w) "Noto Sans"(w) "Noto Sans Brahmi"(w) "Noto Sans"(w) "Noto Sans Kaithi"(w) "Noto Sans"(w) "Noto Sans Vai"(w) "Noto Sans"(w) "Noto Sans Osmanya"(w) "Noto Sans"(w) "Lohit Odia"(w) "Estrangelo Edessa"(w) "Noto Sans Syriac Estrangela"(w) "Noto Sans Syriac Eastern"(w) "Noto Sans Syriac Western"(w) "Euphemia UCAS"(w) "Noto Sans UI"(w) "Noto Sans"(w) "Droid Sans"(w) "DejaVu Sans"(w) "IPAPGothic"(w) "Baekmuk Dotum"(w) "sans-serif"(s) "Roya"(w) "Koodak"(w) "Terafik"(w) "Helvetica"(w) "Liberation Sans"(w) "Arial"(w) "Noto Serif"(w) "Droid Serif"(w) "DejaVu Serif"(w) "IPAPMincho"(w) "Baekmuk Batang"(w) "serif"(w) "serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "serif"(w) "serif"(w) "serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "sans-serif"(w) "serif"(w) "sans-serif"(w) "serif"(w)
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
... rest truncated
```

The fonts set in `fontconfig.defaultFonts` appears quite at the end of the sort result (`"DejaVu Sans"(w) "IPAPGothic"(w) "Baekmuk Dotum"(w)` ).
So it seems that for some reason the settings in `98-nixos.conf` have a lower priority than other setting files.

Config files loaded:

```
> FC_DEBUG=1024 fc-match sans -s
FC_DEBUG=1024
        Loading config file /etc/fonts/2.11/fonts.conf
        Scanning config dir /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/10-scale-bitmap-fonts.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/20-unhint-small-vera.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/30-metric-aliases.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/30-urw-aliases.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/40-nonlatin.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/45-latin.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/49-sansserif.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/60-latin.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/65-fonts-persian.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/65-nonlatin.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/69-unifont.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/80-delicious.conf
        Loading config file /nix/store/zqzccqwyz0vaqkq16vk72j2ra8ak6i6s-fontconfig-2.11.1/etc/fonts/conf.d/90-synthetic.conf
        Scanning config dir /etc/fonts/2.11/conf.d
        Loading config file /etc/fonts/2.11/conf.d/00-nixos.conf
        Loading config file /etc/fonts/2.11/conf.d/52-fontconfig-ultimate.conf
        Scanning config dir /nix/store/kid35wdkq2bfck7kmcf4ia2pmkfkxn8y-fontconfig-ultimate-20141123/etc/fonts/presets/free
... truncating ultimate settings files ...
        Loading config file /etc/fonts/2.11/conf.d/98-nixos.conf
        Loading config file /etc/fonts/2.11/conf.d/99-user.conf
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
```

Caching information:

```
> FC_DEBUG=32 fc-cache -r -v | grep ipa
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype: Raw pattern:
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipag.ttf"(s)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipag.ttf"(w)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipagp.ttf"(s)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipagp.ttf"(w)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipam.ttf"(s)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipam.ttf"(w)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipamp.ttf"(s)
        file: "/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipamp.ttf"(w)
Re-scanning /nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03: caching, new cache contents: 0 fonts, 1 dirs
Re-scanning /nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share: caching, new cache contents: 0 fonts, 1 dirs
Re-scanning /nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
```

IPA Fonts availability:

```
> fc-list :lang=ja
/nix/store/zwcwinijsryax739lim93fb9l6q24hhw-font-misc-misc-1.1.2/lib/X11/fonts/misc/12x13ja.pcf.gz: Fixed:style=ja
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipamp.ttf: IPA P明朝,IPAPMincho:style=Regular
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipagp.ttf: IPA Pゴシック,IPAPGothic:style=Regular
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipag.ttf: IPAゴシック,IPAGothic:style=Regular
/nix/store/zwcwinijsryax739lim93fb9l6q24hhw-font-misc-misc-1.1.2/lib/X11/fonts/misc/18x18ko.pcf.gz: Fixed:style=ko
/nix/store/qjzppncbdidl8wbbkj3q776wn5gcmcrg-ipafont-003.03/share/fonts/opentype/ipam.ttf: IPA明朝,IPAMincho:style=Regular
/nix/store/zwcwinijsryax739lim93fb9l6q24hhw-font-misc-misc-1.1.2/lib/X11/fonts/misc/18x18ja.pcf.gz: Fixed:style=ja
```
