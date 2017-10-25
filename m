From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sway module: make it useful to end user
Date: Wed, 25 Oct 2017 18:41:32 +0000
Message-ID: <30800.c339430053@nixpkgs.nixlore.dev>
In-Reply-To: <30800@nixpkgs.nixlore.dev>
References: <30800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30800#issuecomment-339430053
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sway fails to build documentation:

```
[  1%] swaylock.1
a2x: WARNING: --destination-dir option is only applicable to HTML based outputs
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam navig.graphics 0 --stringparam admon.textlabel 1 --stringparam admon.graphics 0  "/nix/store/nlp6x6w8ypx829yrj48qxxkvv5zl3g8a-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl" "/build/sway-0.14.0-src/build/bin/swaylock.1.xml" returned non-zero exit status 5
make[2]: *** [swaylock/CMakeFiles/man-swaylock.1.dir/build.make:61: bin/swaylock.1] Error 1
make[1]: *** [CMakeFiles/Makefile2:915: swaylock/CMakeFiles/man-swaylock.1.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/vx1kwab0zndlbfjnqrx2k9iydaz6ap82-sway-0.14.0.drv' failed with exit code 2
cannot build derivation '/nix/store/jrghrqm8yvkdd16k3qn1jph89jalbfk7-sway-wrapped.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jkz6lnwz4jb28pzys6mf28nwlpga19h8-nixos-system-turingmachine-18.03.git.17eb514.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jkz6lnwz4jb28pzys6mf28nwlpga19h8-nixos-system-turingmachine-18.03.git.17eb514.drv' failed
```
