From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.gcc fails to build on OS X
Date: Fri, 01 Sep 2017 02:57:30 +0000
Message-ID: <6148.c326474907@nixpkgs.nixlore.dev>
In-Reply-To: <6148@nixpkgs.nixlore.dev>
References: <6148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6148#issuecomment-326474907
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, it was because the configure script decided `limits.h` did not exist, and clobbered all such includes so things would fail in this far more confusing fashion, sigh. Weirder still, the underling `gcc -E` that configure used to test for the existence of the header, succeeded. @globin and @fpletz figured out that while the command succeeded, the wrapper scripts were pushing some extra stuff onto `stderr`, which caused the configure script to fail the test despite the happy exit status.

Yay.
