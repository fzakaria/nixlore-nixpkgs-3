From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs is broken on kernel 4.16
Date: Fri, 22 Jun 2018 08:06:33 +0000
Message-ID: <39225.c399358907@nixpkgs.nixlore.dev>
In-Reply-To: <39225@nixpkgs.nixlore.dev>
References: <39225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39225#issuecomment-399358907
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally! https://github.com/clefru/nixpkgs/commit/07b543cb6612c281bc5755c5dff4be74ec8498e9 has a fix for release-18.03. I'll open a proper PR against master.

[2bc2f688fdf8808de4f36be563ccdb0bde7c0c54](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=2bc2f688fdf8808de4f36be563ccdb0bde7c0c54) changed the way gcc-x86_64-has-stack-protector.sh is used in the kernel Makefile. This script to my preliminary analysis gives two different results, when run in the kernel compilation, and then when it is run when compiling spl/zfs. The difference is that the kernel cflags are slightly different in that: `-DCONFIG_CC_STACKPROTECTOR` is present for the kernel and is not for the spl/zfs compilation run. (That was hard to spot in a wall of text)

My fix above just forces the stack-protector detection script to always answer "y", because we know exactly which GCC we are compiling against. I should probably look into why the script answers differently, but for the moment that's good enough.
