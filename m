From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Illegal Instruction: 4 on macOS 10.12 Sierra
Date: Mon, 10 Oct 2016 14:44:42 +0000
Message-ID: <17372.c252642217@nixpkgs.nixlore.dev>
In-Reply-To: <17372@nixpkgs.nixlore.dev>
References: <17372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17372#issuecomment-252642217
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status update: I have a full build from scratch working on Sierra but there's one fairly easy to fix bug preventing it from running on El Cap that I'll fix tonight. I'll probably just push to master after that since master is completely broken on Sierra right now, unless anyone objects.

The fix should address the `clock_gettime` issue as well as a few things like it. I consider it a bit of a stopgap until we have a working `libc` (and maybe `libsyscall`) but it's using a similar approach to the one that kept `libSystem` working from 10.9 to 10.11, so it should be reasonably stable.
