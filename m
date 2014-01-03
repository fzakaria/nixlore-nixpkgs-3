From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Fri, 03 Jan 2014 10:09:26 +0000
Message-ID: <1302.c31514200@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-31514200
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still seems to cause a minor regression against master, e.g. http://hydra.nixos.org/build/7592655/nixlog/1/tail-reload

After running with "set -x", I see a more informing log (which made me think this change is responsible):

```
++ echo '/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/.guile-snarf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/hi3ilr5n931p3330xx3bkn2rdhmp3xmb-bash-4.2-p45/bin/sh  "'
/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/.guile-snarf-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/hi3ilr5n931p3330xx3bkn2rdhmp3xmb-bash-4.2-p45/bin/sh  "
++ sed -i -e '1 s|.*|#\!/nix/store/hi3ilr5n931p3330xx3bkn2rdhmp3xmb-bash-4.2-p45/bin/sh  |' /nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/.guile-snarf-wrapped
++ for f in '$(find "$dir" -type f -perm +0100)'
+++ head -1 /nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile-config
+++ head -c +2
++ '[' '#!' '!=' '#!' ']'
+++ head -1 /nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile-config
+++ tail -c +3
++ oldInterpreterLine='/nix/store/znipn0pgj8nsnlln73vsj1pvk0lj1r03-guile-1.8.8/bin/guile \'
++ read oldPath arg0 args
+ exitHandler
+ exitCode=1
+ set +e
+ closeNest
+ '[' 3 -gt 0 ']'
+ stopNest
+ nestingLevel=2
+ echo -en '\033[q'
ESC[q+ '[' 2 -gt 0 ']'
+ stopNest
+ nestingLevel=1
+ echo -en '\033[q'
ESC[q+ '[' 1 -gt 0 ']'
+ stopNest
+ nestingLevel=0
+ echo -en '\033[q'
ESC[q+ '[' 0 -gt 0 ']'
+ '[' -n '' ']'
+ '[' 1 '!=' 0 ']'
+ runHook failureHook
+ local hookName=failureHook
+ case "$(type -t $hookName)" in
++ type -t failureHook
+ eval ''
+ '[' -n '' ']'
+ exit 1
```

I quite don't understand, hopefully someone of you will.
