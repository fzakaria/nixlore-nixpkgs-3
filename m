From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.starlette: 0.12.4 -> 0.12.7
Date: Fri, 23 Aug 2019 20:44:43 +0000
Message-ID: <67092.c524456222@nixpkgs.nixlore.dev>
In-Reply-To: <67092@nixpkgs.nixlore.dev>
References: <67092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67092#issuecomment-524456222
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build on darwin fails, on macos 10.13 the actual error is
```
src/unix/darwin-proctitle.c:33:11: fatal error: 'ApplicationServices/ApplicationServices.h' file not found
# include <ApplicationServices/ApplicationServices.h>
          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:2348: src/unix/libuv_la-darwin-proctitle.lo] Error 1
make: *** Waiting for unfinished jobs....
src/unix/fsevents.c:49:10: fatal error: 'CoreServices/CoreServices.h' file not found
#include <CoreServices/CoreServices.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make: *** [Makefile:2355: src/unix/libuv_la-fsevents.lo] Error 1
```
~which is weird because those are included in `propagatedBuildInputs` already~ I'm being stupid - this is a build failure for `python37Packages.uvloop`
