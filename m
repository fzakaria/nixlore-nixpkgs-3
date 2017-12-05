From: "moredhel" <moredhel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lisp-modules generation broke/flaky?
Date: Tue, 05 Dec 2017 13:27:29 +0000
Message-ID: <32344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32344
X-GitHub-Login: moredhel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Running `nix-shell --run 'quicklisp-to-nix .'` fails to complete. See the backtrace below.

I have run this on two machines. The second machine has been stuck on:
`Examining system clack-v1-compat`, for the past 5 hours.
### Steps to reproduce
```
git checkout 1f6a0e9b7607fecaf80d5504d3b59da29ebbdeb8
cd pkgs/development/lisp-modules/
nix-shell --run 'quicklisp-to-nix .'
```
## Technical details
```
Examining system pgloader
WARNING: Unable to use cache for system pgloader.
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AAC383}>
 with command (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info"
               "--cacheDir" "/run/user/1000/tmp.6FrUEkO1vA/" "pgloader")
 exited with error code 1
Fatal condition:
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AB9853}>
 with command (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader")
 exited with error code 1
Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {1001ED0083}>
0: ((LAMBDA NIL :IN UIOP/IMAGE:PRINT-BACKTRACE))
1: ((FLET "THUNK" :IN UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX))
2: (SB-IMPL::%WITH-STANDARD-IO-SYNTAX #<CLOSURE (FLET "THUNK" :IN UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX) {7FFFF037766B}>)
3: (UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX #<CLOSURE (LAMBDA NIL :IN UIOP/IMAGE:PRINT-BACKTRACE) {1003AC88EB}> :PACKAGE :CL)
4: (UIOP/IMAGE:PRINT-CONDITION-BACKTRACE #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1003AC81D3}> :STREAM #<SB-SYS:FD-STREAM for "standard error" {1001ED82F3}> :COUNT NIL)
5: (UIOP/IMAGE:HANDLE-FATAL-CONDITION #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1003AC81D3}>)
6: (SB-KERNEL::%SIGNAL #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1003AC81D3}>)
7: (CERROR "IGNORE-ERROR-STATUS" UIOP/RUN-PROGRAM:SUBPROCESS-ERROR :COMMAND (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader") :CODE 1 :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AB9853}>)
8: (UIOP/RUN-PROGRAM::%CHECK-RESULT 1 :COMMAND (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader") :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AB9853}> :IGNORE-ERROR-STATUS NIL)
9: (UIOP/RUN-PROGRAM::%USE-LAUNCH-PROGRAM (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader") :OUTPUT :STRING)
10: (QL-TO-NIX::RAW-SYSTEM-INFO "pgloader")
11: (QL-TO-NIX::SYSTEM-DATA "pgloader")
12: (QL-TO-NIX::SYSTEMS-CLOSURE ("3bmd" "alexandria" "array-utils" "asdf-system-connections" "babel" "blackbird" "bordeaux-threads" "caveman" "cffi" "cffi-grovel" "chipz" "circular-streams" ...))
13: (QL-TO-NIX::QL-TO-NIX ".")
14: ((LABELS QL-TO-NIX::MAKE-GO :IN QL-TO-NIX::MAIN) #P"/run/user/1000/tmp.6FrUEkO1vA/")
15: ((LAMBDA (QL-TO-NIX::*CACHE-DIR*) :IN QL-TO-NIX::MAIN) #P"/run/user/1000/tmp.6FrUEkO1vA/")
16: (QL-TO-NIX-UTIL::CALL-WITH-TEMPORARY-DIRECTORY #<CLOSURE (LAMBDA (QL-TO-NIX::*CACHE-DIR*) :IN QL-TO-NIX::MAIN) {1001EDEDAB}>)
17: ((LAMBDA NIL :IN UIOP/IMAGE:RESTORE-IMAGE))
18: (UIOP/IMAGE:CALL-WITH-FATAL-CONDITION-HANDLER #<CLOSURE (LAMBDA NIL :IN UIOP/IMAGE:RESTORE-IMAGE) {1001EDD18B}>)
19: ((FLET "WITHOUT-INTERRUPTS-BODY-26" :IN SB-EXT:SAVE-LISP-AND-DIE))
20: ((LABELS SB-IMPL::RESTART-LISP :IN SB-EXT:SAVE-LISP-AND-DIE))
Above backtrace due to this condition:
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AB9853}>
 with command (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader")
 exited with error code 1
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {1003AB9853}>
 with command (#P"/nix/store/6yx05zcgfh9qwls4fvg0k60h6l7j52ax-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "pgloader")
 exited with error code 1
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03pre120398.aeff3080d0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - channels(<user>): `"nixpkgs-18.03pre120540.b8f7027360"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32344
