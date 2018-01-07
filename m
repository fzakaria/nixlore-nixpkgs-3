From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binfmt_misc support for cross compiling
Date: Sun, 07 Jan 2018 20:12:46 +0000
Message-ID: <33553.c355849014@nixpkgs.nixlore.dev>
In-Reply-To: <33553@nixpkgs.nixlore.dev>
References: <33553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33553#issuecomment-355849014
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a ton of experience with QEMU user mode, but I use it to build Docker images for armv6l and armv7l on Travis CI and it has worked reliably there. It might not work in all cases, but it seems better than disabling most tests while cross compiling.

I have considered using a full VM for compiling for ARM, and while it might be faster than any of my ARM hardware, I'd rather not have the overhead of emulation while running the compiler. QEMU user mode would allow the compiler to run natively, while only using emulation for things like tests.
