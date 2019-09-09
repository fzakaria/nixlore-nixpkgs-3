From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `quicklisp-to-nix` fails on the `cffi` module
Date: Mon, 09 Sep 2019 21:35:42 +0000
Message-ID: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to add a lisp package but `quicklisp-to-nix` fails on the existing `cffi` package. If I understand well, this has been working and for some reasons, it is no longer the case.

Here is the error log:
```
nix-shell --run "quicklisp-to-nix ."
Caching fasl files in /run/user/1000/tmp.5Md8XhRSgb/
Examining system 3bmd
Examining system alexandria
Examining system array-utils
Examining system asdf-system-connections
Examining system babel
Examining system blackbird
Examining system bordeaux-threads
Examining system caveman
Examining system cffi
WARNING: Unable to use cache for system cffi.
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {10024783C3}>
 with command (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info"
               "--cacheDir" "/run/user/1000/tmp.5Md8XhRSgb/" "cffi")
 exited with error code 1
Fatal condition:
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}>
 with command (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi")
 exited with error code 1
Backtrace for: #<SB-THREAD:THREAD "main thread" RUNNING {10004F04C3}>
0: ((LAMBDA NIL :IN UIOP/IMAGE:PRINT-BACKTRACE))
1: ((FLET "THUNK" :IN UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX))
2: (SB-IMPL::%WITH-STANDARD-IO-SYNTAX #<CLOSURE (FLET "THUNK" :IN UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX) {7FD52FB8F60B}>)
3: (UIOP/STREAM:CALL-WITH-SAFE-IO-SYNTAX #<CLOSURE (LAMBDA NIL :IN UIOP/IMAGE:PRINT-BACKTRACE) {10024995CB}> :PACKAGE :CL)
4: (UIOP/IMAGE:PRINT-CONDITION-BACKTRACE #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1002498293}> :STREAM #<SB-SYS:FD-STREAM for "standard error" {1001AA0173}> :COUNT NIL)
5: (UIOP/IMAGE:HANDLE-FATAL-CONDITION #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1002498293}>)
6: (SB-KERNEL::%SIGNAL #<UIOP/RUN-PROGRAM:SUBPROCESS-ERROR {1002498293}>)
7: (CERROR "IGNORE-ERROR-STATUS" UIOP/RUN-PROGRAM:SUBPROCESS-ERROR :COMMAND (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi") :CODE 1 :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}>)
8: (UIOP/RUN-PROGRAM::%CHECK-RESULT 1 :COMMAND (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi") :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}> :IGNORE-ERROR-STATUS NIL)
9: (UIOP/RUN-PROGRAM::%USE-LAUNCH-PROGRAM (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi") :OUTPUT :STRING)
10: (QL-TO-NIX::RAW-SYSTEM-INFO "cffi")
11: (QL-TO-NIX::SYSTEM-DATA "cffi")
12: (QL-TO-NIX::SYSTEMS-CLOSURE ("3bmd" "alexandria" "array-utils" "asdf-system-connections" "babel" "blackbird" "bordeaux-threads" "caveman" "cffi" "cffi-grovel" "chipz" "circular-streams" ...))
13: (QL-TO-NIX::QL-TO-NIX ".")
14: ((LABELS QL-TO-NIX::MAKE-GO :IN QL-TO-NIX::MAIN) #P"/run/user/1000/tmp.5Md8XhRSgb/")
15: ((LAMBDA (QL-TO-NIX::*CACHE-DIR*) :IN QL-TO-NIX::MAIN) #P"/run/user/1000/tmp.5Md8XhRSgb/")
16: (QL-TO-NIX-UTIL::CALL-WITH-TEMPORARY-DIRECTORY #<CLOSURE (LAMBDA (QL-TO-NIX::*CACHE-DIR*) :IN QL-TO-NIX::MAIN) {1001AA6F5B}>)
17: ((LAMBDA NIL :IN UIOP/IMAGE:RESTORE-IMAGE))
18: (UIOP/IMAGE:CALL-WITH-FATAL-CONDITION-HANDLER #<CLOSURE (LAMBDA NIL :IN UIOP/IMAGE:RESTORE-IMAGE) {1001AA53EB}>)
19: ((FLET SB-UNIX::BODY :IN SB-EXT:SAVE-LISP-AND-DIE))
20: ((FLET "WITHOUT-INTERRUPTS-BODY-7" :IN SB-EXT:SAVE-LISP-AND-DIE))
21: ((LABELS SB-IMPL::RESTART-LISP :IN SB-EXT:SAVE-LISP-AND-DIE))
Above backtrace due to this condition:
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}>
 with command (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi")
 exited with error code 1
Subprocess #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}>
 with command (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi")
 exited with error code 1
```
Any ideas?

cc @7c6f434c @bradleyjensen

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68384
