From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-tools: 3.0.12 -> 3.5.8
Date: Fri, 30 Jun 2017 09:37:24 +0000
Message-ID: <26515.r47347471@nixpkgs.nixlore.dev>
In-Reply-To: <26515@nixpkgs.nixlore.dev>
References: <26515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26515#pullrequestreview-47347471
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This fails to build with nixpkgs master on NixOS with the following error:

```
# pkg-config --cflags openssl
pkg-config: exec: "pkg-config": executable file not found in $PATH
+ exitHandler
+ exitCode=2
+ set +e
+ closeNest
+ '[' 1 -gt 0 ']'
+ stopNest
+ nestingLevel=0
+ echo -en '\033[q'
+ '[' 0 -gt 0 ']'
+ '[' -n '' ']'
+ '[' 2 '!=' 0 ']'
+ runHook failureHook
+ local hookName=failureHook
+ shift
+ local var=failureHook
+ [[ failureHook =~ Hook$ ]]
+ var+=s
+ eval 'local -a dummy=("${failureHooks[@]}")'
++ dummy=("${failureHooks[@]}")
++ local -a dummy
+ for hook in "_callImplicitHook 0 $hookName" "${dummy[@]}"
+ _eval '_callImplicitHook 0 failureHook'
+ local 'code=_callImplicitHook 0 failureHook'
+ shift
++ type -t _callImplicitHook 0 failureHook
+ '[' function = function ']'
+ eval '_callImplicitHook 0 failureHook "$@"'
++ _callImplicitHook 0 failureHook
++ local def=0
++ local hookName=failureHook
++ case "$(type -t $hookName)" in
+++ type -t failureHook
++ '[' -z '' ']'
++ return 0
+ return 0
+ '[' -n '' ']'
+ exit 2
builder for ‘/nix/store/xvblmiisxr7lwgidx367zdiy5iz2c1vr-mongo-tools-3.5.8.drv’ failed with exit code 2
error: build of ‘/nix/store/xvblmiisxr7lwgidx367zdiy5iz2c1vr-mongo-tools-3.5.8.drv’ failed
```
