From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Mon, 14 Sep 2015 18:19:00 +0000
Message-ID: <9809.c140165174@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-140165174
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, once you do this, the next thing that happens is that, once clang is built, you will run into the linker problems again as described in #2208 (can't find `-lSystem`). So far, the only way I've been able to get around that is to add:

<pre>
export NIX_LDFLAGS_AFTER+=" -L/usr/lib"
export NIX_ENFORCE_PURITY=
</pre>

to the Darwin stage 3 stdenv prehook.

I've worked on it for 2 days and am really perplexed why the linker needs this when bootstrapped with the 10.11 command-line tools, but I don't understand the clang/ld wrapper script very well.
