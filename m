From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] FreeType 2.7.1 and Fontconfig defaults
Date: Fri, 31 Mar 2017 23:40:06 +0000
Message-ID: <23819.c290866186@nixpkgs.nixlore.dev>
In-Reply-To: <23819@nixpkgs.nixlore.dev>
References: <23819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23819#issuecomment-290866186
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fonts NixOS config

~~~~
{
    font.fontconfig.enable = true;
    # plus a long list of fonts
    # is all there is
}
~~~~

While I like that after this or the previous font patchset now I don't
need to add `autohint=true` to random configs, on today's master with

    xftfont unifont:size=12:antialias=false

in conky "C", "X", "Y", and "x" glyphs look really ugly (aka "fontconfig
ugly broken letters", for SEO, or "some strokes turn into dotted lines
or look as if display had some random pixels stuck" for humans).

See for yourself with

    conky -c ./file.rc

with the following file.rc:

~~~~
background no
out_to_console no
out_to_stderr no

alignment top_left
gap_x 20
gap_y 20
minimum_size 400 400
maximum_width 400

double_buffer yes
own_window yes
own_window_class Conky
own_window_type override
own_window_transparent yes

use_xft yes
xftfont unifont:size=12:antialias=false

default_color white

TEXT
ABCDEFGHIJKLMNOPQRSTUVWXYZ
abcdefghijklmnopqrstuvwxyz
~~~~

The diff of

   FC_DEBUG=1 fc-match 'unifont:size=12:antialias=false'

outputs between configurations gives

~~~~
--- older
+++ newer
@@ -1,6 +1,6 @@
 FC_DEBUG=1
-Match Pattern has 25 elts (size 32)
-	family: "unifont"(s) [censored for privacy]
+Match Pattern has 27 elts (size 32)
+	family: "unifont"(s) [censored for privacy]
 	familylang: "en"(s) "en-us"(w)
 	stylelang: "en"(s) "en-us"(w)
 	fullnamelang: "en"(s) "en-us"(w)
@@ -9,18 +9,20 @@
 	width: 100(i)(s)
 	size: 12(f)(s)
 	pixelsize: 12.5(f)(s)
-	antialias: False(s)
-	hintstyle: 1(i)(w)
-	hinting: True(s)
+	antialias: False(s) True(w) True(w)
+	hintstyle: 1(i)(w) 1(i)(w) 1(i)(w)
+	hinting: True(w) True(w)
 	verticallayout: False(s)
-	autohint: False(s)
+	autohint: True(w) False(w)
 	globaladvance: True(s)
 	dpi: 75(f)(s)
+	rgba: 1(i)(w) 1(i)(w)
 	scale: 1(f)(s)
 	lang: "en"(w)
 	fontversion: 2147483647(i)(s)
 	embeddedbitmap: True(s)
 	decorative: False(s)
+	lcdfilter: 1(i)(w) 1(i)(w)
 	namelang: "en"(s)
 	prgname: "fc-match"(s)
 	symbol: False(s)
@@ -39,7 +41,7 @@
 	width: 100(i)(w)
 	spacing: 90(i)(w)
 	foundry: "PfEd"(w)
-	file: "/nix/store/[censored]-unifont-9.0.06/share/fonts/truetype/unifont.ttf"(w)
+	file: "/nix/store/[censored]-unifont-9.0.06/share/fonts/truetype/unifont.ttf"(w)
 	index: 0(i)(w)
 	outline: True(w)
 	scalable: True(w)
~~~~

Meanwhile

   (set-default-font "unifont:size=16:antialias=false")

in Emacs, while still looking pretty ugly, doesn't produce any glitches
(`size=12` is way too small to see).

`FreeMono` font looks fine with the current default config, but its too
wide for my conky.

Adding `autohint=false` to that conky line with `unifont` doesn't change
a thing. Removing `antialias=false` from there helps, but then my brain
starts interpreting the resulting fuzzyness of antialiased `unifont` as
me losing a contact lens or something. Which is disabling, since I use
conky to display a lot of important stuff (e.g. org-agenda) and look at
it frequently. I tried to tinker with the rest of the options that
changed to no avail.

Also, generally, changes like

-	autohint: False(s)
+	autohint: True(w) False(w)

look suspicious to me. Not the "False -> True" part, but the
multiplication part. I use the super-vanilla one-line default config,
why does the default config produce some overrides? (I assume those
sequences are overrides.)

In the worst case, I can live with ugly glyphs in conky, but this feels
like a regression to me.
