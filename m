From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compiling native gcc for AArch64 fails with "unable to emulate HF" error
Date: Sun, 18 Feb 2018 23:31:17 +0000
Message-ID: <35106.c366558317@nixpkgs.nixlore.dev>
In-Reply-To: <35106@nixpkgs.nixlore.dev>
References: <35106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35106#issuecomment-366558317
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was running into the same errors while trying to figure out the kernel cross compiling issue. It took me longer than I'd like to admit to figure out that it was trying to cross compile a native GCC. I got the same error as you on aarch64, and a totally different error on armv7l.

My guess for why cross compiling fails is that we are building GCC 7 using GCC 6. Normally, GCC builds itself using its 3 stage bootstrapping process, which avoids issues with version mismatches, but this cannot be done when cross compiling. We should look at this again after the GCC 7 branch is merged and see if the errors still occur.
