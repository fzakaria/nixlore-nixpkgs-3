From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latex2html: init at 2016
Date: Wed, 11 Jan 2017 21:38:25 +0000
Message-ID: <21802.c272002869@nixpkgs.nixlore.dev>
In-Reply-To: <21802@nixpkgs.nixlore.dev>
References: <21802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21802#issuecomment-272002869
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build contains spurious leftover to the build directory. Compiling a document to html results in the following error:

```
$ latex2html main.tex
Error: '/tmp/nix-build-latex2html-2016.drv-0' not usable as temporary directory.
$ grep /tmp/nix-build-latex2html-2016.drv-0 $(which latex2html)                                                                                                        
    $TEXEXPAND = "$PERL /tmp/nix-build-latex2html-2016.drv-0/latex2html-2016${dd}texexpand";
    $PSTOIMG   = "$PERL /tmp/nix-build-latex2html-2016.drv-0/latex2html-2016${dd}pstoimg";
    $ICONSERVER = L2hos->path2URL("/tmp/nix-build-latex2html-2016.drv-0/latex2html-2016${dd}icons");
    $RGBCOLORFILE = "/tmp/nix-build-latex2html-2016.drv-0/latex2html-2016${dd}styles${dd}rgb.txt";
    $CRAYOLAFILE = "/tmp/nix-build-latex2html-2016.drv-0/latex2html-2016${dd}styles${dd}crayola.txt";
```
