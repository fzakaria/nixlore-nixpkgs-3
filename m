From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Regression caused by "xorg-server: enable DRI3 (close #5381)"
Date: Fri, 16 Jan 2015 21:02:39 +0000
Message-ID: <5583.c70321666@nixpkgs.nixlore.dev>
In-Reply-To: <5583@nixpkgs.nixlore.dev>
References: <5583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5583#issuecomment-70321666
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting that commit doesn't change the display-manager log (still has that XKEYBOARD warning). (Weird, I thought I had checked that while git bisecting...)

Also, just now I had fully responsive terminal but lagging keyboard in put in gedit. Which is opposite to what I experienced when bisecting. I really don't see the pattern here :-/  I'm wondering whether the issue may come and go also _while_ the computer is running...

I will run my system with the commit reverted for a while and see if the keyboard input latency is stable (over time).
