From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attr: fix issues with 2.4.48
Date: Mon, 14 Jan 2019 22:04:08 +0000
Message-ID: <53946.c454179129@nixpkgs.nixlore.dev>
In-Reply-To: <53946@nixpkgs.nixlore.dev>
References: <53946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53946#issuecomment-454179129
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know much about the change but either it's wrong and should be reverted or it's "right" and non-compliant programs should have their usage flagged or rejected

Upstream's reasoning (which sounds sane to me, at least since we haven't really seen tons of failures)
> Remove <attr/xattr.h> and the syscall wrappers
The xattr syscalls are provided by glibc since ages, so there is no need to use
the indirect system call "syscall" anymore.  This removes the need for the
<attr/xattr.h> header; use <sys/xattr.h> instead.

http://git.savannah.nongnu.org/cgit/attr.git/commit/?id=7921157890d07858d092f4003ca4c6bae9fd2c38

The syscall wrappers have been [partially reverted](http://git.savannah.nongnu.org/cgit/attr.git/commit/?id=14adc898a36948267bfe5c63b399996879e94c98), which I included as a patch.
