From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mblaze: 0.5 -> 0.5.1
Date: Thu, 28 Mar 2019 20:05:51 +0000
Message-ID: <57315.c477751149@nixpkgs.nixlore.dev>
In-Reply-To: <57315@nixpkgs.nixlore.dev>
References: <57315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57315#issuecomment-477751149
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> clang   mdeliver.o blaze822.o mymemmem.o mytimegm.o seq.o slurp.o mystrverscmp.o  -liconv -o mdeliver
Undefined symbols for architecture x86_64:
  "_utimensat", referenced from:
      _deliver in mdeliver.o
ld: symbol(s) not found for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [<builtin>: mdeliver] Error 1

Apparently that's a common problem on macOS, and the most common fix seems to be [to install xcode](https://github.com/rbenv/ruby-build/issues/1133#issuecomment-331498031)..

@leahneukirchen You wrote [the commit that introduced `utimensat`](https://github.com/leahneukirchen/mblaze/commit/8d09a533), would it be possible to avoid that function because it's not available by default on macOS?

Alternatively including gnulib might solve the issue, as it seems to [implements a replacement](https://www.gnu.org/software/gnulib/manual/html_node/utimensat.html)
