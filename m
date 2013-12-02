From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchShebangs: rewrite ".../bin/env python" to /nix/store/.../python
Date: Mon, 02 Dec 2013 23:55:05 +0000
Message-ID: <1302.c29670965@nixpkgs.nixlore.dev>
In-Reply-To: <1302@nixpkgs.nixlore.dev>
References: <1302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1302#issuecomment-29670965
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems reproducible -- with `set -x` I'm getting tail:

```
patching script interpreter paths
++ local dir=/nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3
++ local f
++ local oldPath
++ local newPath
++ local arg0
++ local args
++ local oldInterpreterLine
++ local newInterpreterLine
+++ find /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3 -type f -perm +0100
++ for f in '$(find "$dir" -type f -perm +0100)'
+++ head -1 /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perldoc
+++ head -c +2
++ '[' '#!' '!=' '#!' ']'
+++ head -1 /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perldoc
+++ tail -c +3
++ oldInterpreterLine=/nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perl
++ read oldPath arg0 args
+++ echo /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perl
+++ grep -q '/bin/env$'
++ '[' /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perl = '' ']'
++++ basename /nix/store/5ljdhjx0klxwjm04g7pza3agvivb9ad5-perl-5.16.3/bin/perl
+++ command -v perl
++ newPath=
+ exitHandler
+ exitCode=1
+ set +e
+ closeNest
+ '[' 3 -gt 0 ']'
+ stopNest
+ nestingLevel=2
+ echo -en '\033[q'
+ '[' 2 -gt 0 ']'
+ stopNest
+ nestingLevel=1
+ echo -en '\033[q'
+ '[' 1 -gt 0 ']'
+ stopNest
+ nestingLevel=0
+ echo -en '\033[q'
+ '[' 0 -gt 0 ']'
+ '[' -n '' ']'
+ '[' 1 '!=' 0 ']'
+ runHook failureHook
+ local hookName=failureHook
+ case "$(type -t $hookName)" in
++ type -t failureHook
+ eval ''
+ '[' -n '' ']'
+ exit 1
builder for `/nix/store/kb883ln2x7g52517wi7fw6s34c1kymll-perl-5.16.3.drv' failed with exit code 1
```

I've got no energy today to try to find the cause.
