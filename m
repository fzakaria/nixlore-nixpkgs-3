From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Make Nixpkgs docs less frustrating to hack on
Date: Sun, 25 Mar 2018 09:15:51 +0000
Message-ID: <37749.c375956267@nixpkgs.nixlore.dev>
In-Reply-To: <37749@nixpkgs.nixlore.dev>
References: <37749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37749#issuecomment-375956267
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. Only running `make` a second time results in the following error:
```console
$ make
make
make: Circular manual-full.xml <- manual-full.xml dependency dropped.
jing "$RNG" manual-full.xml
Picked up _JAVA_OPTIONS: -Dawt.useSystemAAFontSettings=lcd -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel
mkdir -p out/html
xsltproc $xsltFlags \
        --nonet --xinclude \
        --output out/html/index.html \
        "$XSL/docbook/xhtml/docbook.xsl" \
        ./manual-full.xml
cp ./style.css out/html/style.css
mkdir -p out/html/images/callouts
cp "$XSL/docbook/images/callouts/"*.gif out/html/images/callouts/
cp: cannot create regular file 'out/html/images/callouts/10.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/11.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/12.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/13.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/14.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/15.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/1.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/2.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/3.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/4.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/5.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/6.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/7.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/8.gif': Permission denied
cp: cannot create regular file 'out/html/images/callouts/9.gif': Permission denied
make: *** [Makefile:19: out/html/index.html] Error 1
```
