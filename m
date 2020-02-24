From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Mon, 24 Feb 2020 16:55:57 +0000
Message-ID: <80961.c590433895@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-590433895
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I apparently missed this syscall between 2.25 and 2.26; perhaps I was confused by this line (HOWTO above the diff):
> .long sys_ni_syscall    /* sys_prlimit64  340 */

There might be more.  It's well possible I've missed other missing syscalls/features, and I don't think anyone has checked for > 2.26 at all.
