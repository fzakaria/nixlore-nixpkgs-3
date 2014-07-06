From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linux kernel CVE-2014-4699
Date: Sun, 06 Jul 2014 19:15:15 +0000
Message-ID: <3196.c48120635@nixpkgs.nixlore.dev>
In-Reply-To: <3196@nixpkgs.nixlore.dev>
References: <3196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3196#issuecomment-48120635
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Andy Lutomirski reported this on `oss-sec` only on Friday, and he has [intentionally left the scope of the problem vague](http://seclists.org/oss-sec/2014/q3/40) to give distros time before he comes out with a PoC or exploitation details. It's unclear how tricky it will be to exploit at this time - but attacks never get worse, only better, and I'm sure some people (probably even my old colleagues) are already working on exploits for this, as many people have reproduced it. Historically `ptrace` vulns have given rise to many good exploits.

I'd suggest we patch it, and the patch will likely apply to every mainstream kernel we're still supporting. It's also unclear (to me, at least) when new stable kernels will come out that fix this. Maybe tomorrow. Or maybe late this week after an exploit is out.

And, as usual, grsecurity already has [sub < 24hr reponse time](https://twitter.com/grsecurity/status/485583859216420864) for such problems. :)
