From: "ragnard" <ragnard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't build working standalone executables using racket
Date: Mon, 14 Dec 2015 09:11:35 +0000
Message-ID: <11698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11698
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating a standalone executable using `raco exe` produces an executable that fails with a contract violation.

**To reproduce**

main.rkt:
``` racket
#lang racket

(module+ main
  (displayln "test"))
```
Build standalone executable:
```
$ raco exe main.rkt
```
Execute:
```
$ ./main 
open-input-bytes: contract violation
  expected: bytes?
  given: #<eof>
  context...:
   embedded-load
```
I've verified with people on #racket irc that the above code should work and produce an executable that prints "test" to the console.

I don't know nearly enough about racket to determine what the problem is, but one guess is that the way they embed racket in the executable assumes some things that nix won't guarantee.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11698
