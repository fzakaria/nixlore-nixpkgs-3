From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: provide fallback for kernels with missing prlimit64
Date: Mon, 24 Feb 2020 17:21:59 +0000
Message-ID: <80961.c590448354@nixpkgs.nixlore.dev>
In-Reply-To: <80961@nixpkgs.nixlore.dev>
References: <80961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80961#issuecomment-590448354
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick look into the log makes me doubtful whether it's worth for us trying to keep the RHEL 6 support.
```
$ git log -p glibc-2.25..glibc-2.30 sysdeps/unix/sysv/linux/x86_64/kernel-features.h sysdeps/unix/sysv/linux/kernel-features.h
```
I fear we'll still be in a state that kind-of works but won't be really reliable, so I don't know who will find that valuable.

_This year RHEL 6 [is transitioning](https://en.wikipedia.org/wiki/Red_Hat_Enterprise_Linux#RHEL_6) to "Extended Life-cycle Support" for another four years, and there are RHEL 7 and even 8 for some time._
