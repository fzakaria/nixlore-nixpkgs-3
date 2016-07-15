From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 09:59:58 +0000
Message-ID: <16978.c232911188@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232911188
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
bfo@whitetip ~
$ ls -l /etc/fonts*
lrwxrwxrwx 1 root root   17 Jul 15 10:51 /etc/fonts.tmp -> /etc/static/fonts

/etc/fonts:
total 8
drwxr-xr-x 3 root root 4096 Jul 15 10:47 2.11
drwxr-xr-x 2 root root 4096 Jul 15 10:47 conf.d
lrwxrwxrwx 1 root root   28 Jul 15 10:47 fonts.conf -> /etc/static/fonts/fonts.conf
```

```
bfo@whitetip ~
$ FC_DEBUG=1024 fc-match sans -s
FC_DEBUG=1024
    Loading config file /etc/fonts/2.11/fonts.conf
    Scanning config dir /etc/fonts/2.11/conf.d
    Loading config file /etc/fonts/2.11/conf.d/00-nixos.conf
    Loading config file /etc/fonts/2.11/conf.d/10-nixos-rendering.conf
    Loading config file /etc/fonts/2.11/conf.d/52-fontconfig-ultimate.conf
    Loading config file /etc/fonts/2.11/conf.d/99-user.conf
FreeMono.ttf: "FreeMono" "нормален"
FreeSans.ttf: "FreeSans" "нормален"
FreeSerif.ttf: "FreeSerif" "нормален"
DejaVuSans.ttf: "DejaVu Sans" "Book"
DejaVuSansMono.ttf: "DejaVu Sans Mono" "Book"
DejaVuSerif.ttf: "DejaVu Serif" "Book"
LiberationMono-Regular.ttf: "Liberation Mono" "Regular"
LiberationSerif-Regular.ttf: "Liberation Serif" "Regular"
luximr.ttf: "Luxi Mono" "Regular"
unifont.ttf: "Unifont" "Medium"
Roboto-Light.ttf: "Roboto" "Light"
DejaVuSerif-Italic.ttf: "DejaVu Serif" "Italic"
LiberationSerif-Italic.ttf: "Liberation Serif" "Italic"
DejaVuSans-BoldOblique.ttf: "DejaVu Sans" "Bold Oblique"
6x13.pcf.gz: "Fixed" "SemiCondensed"
9x15.pcf.gz: "Fixed" "Regular"
```
