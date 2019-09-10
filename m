From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `quicklisp-to-nix` fails on the `cffi` module
Date: Tue, 10 Sep 2019 05:46:13 +0000
Message-ID: <68384.c529780218@nixpkgs.nixlore.dev>
In-Reply-To: <68384@nixpkgs.nixlore.dev>
References: <68384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68384#issuecomment-529780218
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`7: (CERROR "IGNORE-ERROR-STATUS" UIOP/RUN-PROGRAM:SUBPROCESS-ERROR :COMMAND (#P"/nix/store/cmda39qj0pm3mgqc47qh18ch2ing9rpc-quicklisp-to-nix-system-info-1.0.0/bin/quicklisp-to-nix-system-info" "cffi") :CODE 1 :PROCESS #<UIOP/LAUNCH-PROGRAM::PROCESS-INFO {100248C4F3}>)`

This is the command that actually does all the work (so one needs to rerun it with `--verbose` and maybe `--debug` to see what's going on).

On my system there is indeed a problem that iteration over a hash-table of all systems finds a system named `0` as a literal integer; the fun part is that debugger says there is no such key in the hash table (indeed there shouldn't be; indeed 0 is a reasonable contents of an unused key cell in the hash table…).

It looks like some very weird corner case, either in ASDF or in SBCL or in their interaction. Could you try checking out the latest commit that updates QuickLisp packages and preparing the patch there? Hopefully a) this works, b) applying the diff to the current `master` adds the package and it still works.

(This is also useful for checking what is going on)
