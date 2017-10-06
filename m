From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages fail to build due to tests using locks
Date: Fri, 06 Oct 2017 18:58:59 +0000
Message-ID: <28974.c334841773@nixpkgs.nixlore.dev>
In-Reply-To: <28974@nixpkgs.nixlore.dev>
References: <28974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28974#issuecomment-334841773
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have had  the same problem on my NUMA 32core machine, that test is a mess.

More recent thread, summary of some problems: https://lists.gnu.org/archive/html/bug-gnulib/2017-01/msg00009.html

Commit history shows various problems and attempts to fix them through early 2017:
https://github.com/coreutils/gnulib/commits/master/tests/test-lock.c

I'm not sure if it helps, but I /seem/ to recall that the CentOS kernel also has some bug that causes this or perhaps makes it worse.  Unfortunately I'm not finding information on that but that's what my memory says so thought I'd share O:).
