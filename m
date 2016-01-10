From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_drivers: build with older LLVM 3.6
Date: Sun, 10 Jan 2016 19:07:45 +0000
Message-ID: <11367.c170382498@nixpkgs.nixlore.dev>
In-Reply-To: <11367@nixpkgs.nixlore.dev>
References: <11367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11367#issuecomment-170382498
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is related to these bugs filed with [Mesa](https://bugs.freedesktop.org/show_bug.cgi?id=92214) and [LLVM](https://llvm.org/bugs/show_bug.cgi?id=25021). llvm-3.7.0 changed CPU feature detection and as a result invalid instructions are sometimes generated. The issue has been resolved for our current version of Mesa, but these bugs are for Intel CPUs and I'm not sure the situation is fixed with AMD CPUs (which is what I have in the problematic machine).
