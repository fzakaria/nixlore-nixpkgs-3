From: "lambdafu" <lambdafu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Mon, 19 Jun 2017 14:29:44 +0000
Message-ID: <18995.c309457149@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-309457149
X-GitHub-Login: lambdafu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In GnuPG we use the kernel's jitter entropy gatherer, which does not compile when __OPTIMIZE__ is defined.  I spent quite a bit of time tracking down why -O0 does not work as expected, and finally found this issue.  This is really unconventional.
