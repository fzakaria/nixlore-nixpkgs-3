From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The Eclipse executable launcher was unable to locate its companion shared library
Date: Tue, 01 Sep 2015 08:58:13 +0000
Message-ID: <9587.c136640208@nixpkgs.nixlore.dev>
In-Reply-To: <9587@nixpkgs.nixlore.dev>
References: <9587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9587#issuecomment-136640208
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the generated `eclipse` script, removing the `exec` seems to fix the problem:

``` patch
--- /nix/store/ab0nff29jim5vmsgj9phaqg1bh5sgkzh-eclipse-sdk-4.5/bin/eclipse 1970-01-01 01:00:01.000000000 +0100
+++ /tmp/eclipse    2015-09-01 10:56:52.056133253 +0200
@@ -1,4 +1,4 @@
 #! /nix/store/548wfw1i43glkx8lkyjmbg59h6127qky-bash-4.3-p39/bin/bash -e
 export PATH=/nix/store/rf9gx5mr9shzabhhr2rx1sj6k5pv2c3w-openjdk-8u60b24-jre/bin${PATH:+:}$PATH
 export LD_LIBRARY_PATH=/nix/store/26zyb2byw1sqr2afbz6ql3352ri847jd-glib-2.44.1/lib:/nix/store/c62hagflgrp9n1bahmxwlfyn0a2c4kwf-gtk+-2.24.28/lib:/nix/store/mjn78jwnbnskllxrq7r6rp2kw87fq0yn-libXtst-1.2.2/lib:/nix/store/yvm7gs12sn0pdiqy9ij76012wafxzjr6-webkitgtk-2.4.9/lib${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
-exec -a "$0" /nix/store/ab0nff29jim5vmsgj9phaqg1bh5sgkzh-eclipse-sdk-4.5/eclipse/eclipse -configuration $HOME/.eclipse/org.eclipse.platform_4.5.0/configuration "${extraFlagsArray[@]}" "$@"
+/nix/store/ab0nff29jim5vmsgj9phaqg1bh5sgkzh-eclipse-sdk-4.5/eclipse/eclipse -configuration $HOME/.eclipse/org.eclipse.platform_4.5.0/configuration "${extraFlagsArray[@]}" "$@"
```
