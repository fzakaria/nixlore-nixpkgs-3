From: "yunhao94" <yunhao94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lilypond{,-unstable}: fails to find essential fonts
Date: Tue, 22 Dec 2026 09:17:40 +0000
Message-ID: <475517.c7945056119@nixpkgs.nixlore.dev>
In-Reply-To: <475517@nixpkgs.nixlore.dev>
References: <475517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475517#issuecomment-7945056119
X-GitHub-Login: yunhao94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant i think the fix should be applied to the lilypond package rather than the lilypond-with-fonts package, or the lilypond package should not find sans or serif fonts on darwin either, the lilypond-with-fonts only bundles openlilypondfonts which only provides notation fonts

> Confusingly even an empty list of fonts seems to avoid the error

`makeFontsConf` add system fonts paths like $HOME/Library/Fonts to fontconfig on darwin whether with a list of fonts or not, so that lilypond can find sans and serif fonts

> The problem is lilypond wants to read fontconfig default config file from /etc/fonts/fonts.conf, which nix-darwin doesn't create automaticly.

you can varify it with `lilypond -dshow-available-fonts`, without a fontconf, lilypond can only find its notation fonts as the following

```
❱ ./result/bin/lilypond -dshow-available-fonts
GNU LilyPond 2.26.0 (running Guile 3.0)
Fontconfig error: Cannot load default config file: File not found
warning: cannot find fontconfig default config, skipping.

Fontconfig error: No writable cache directories
family Emmentaler-11
 Emmentaler\-11:style=11
family Emmentaler-13
 Emmentaler\-13:style=13
family Emmentaler-14
 Emmentaler\-14:style=14
family Emmentaler-16
 Emmentaler\-16:style=16
family Emmentaler-18
 Emmentaler\-18:style=18
family Emmentaler-20
 Emmentaler\-20:style=20
family Emmentaler-23
 Emmentaler\-23:style=23
family Emmentaler-26
 Emmentaler\-26:style=26
family Emmentaler-Brace
 Emmentaler\-Brace:style=Brace
Config files: /nix/store/3400s30s51f2q89hpa1rs0x8dybjj7my-lilypond-2.26.0/share/lilypond/2.26.0/fonts/00-lilypond-fonts.conf
Config files: /nix/store/3400s30s51f2q89hpa1rs0x8dybjj7my-lilypond-2.26.0/share/lilypond/2.26.0/fonts/99-lilypond-fonts.conf
```
