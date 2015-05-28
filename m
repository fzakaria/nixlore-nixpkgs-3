From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waking from suspend did not work
Date: Thu, 28 May 2015 16:57:15 +0000
Message-ID: <7271.c106487570@nixpkgs.nixlore.dev>
In-Reply-To: <7271@nixpkgs.nixlore.dev>
References: <7271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7271#issuecomment-106487570
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`INFO: rcu_sched self-detected stall on CPU { 3}  (t=21000 jiffies g=3566164 c=3566163 q=756)`
indicates a deadlock and the trace indicates that multiple modules might be involved, among other things the wireless driver (rtl8169) and the graphics driver (firegl). But those showing up might also be purely incidental.
Such things are pretty hard to debug, but if you can find a reproducable test case, which still triggers it with the most recent kernel, I'm certain you will find competent help on the kernel.org mailing lists.
