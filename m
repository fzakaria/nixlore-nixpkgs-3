From: "yotann" <yotann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcre doesn't build with PaX
Date: Mon, 10 Apr 2017 23:07:47 +0000
Message-ID: <19468.c293104202@nixpkgs.nixlore.dev>
In-Reply-To: <19468@nixpkgs.nixlore.dev>
References: <19468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19468#issuecomment-293104202
X-GitHub-Login: yotann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That warning happens because the PCRE library is trying to JIT-compile your regex, and grsecurity is preventing it from doing so. Fortunately, PCRE recovers from the error nicely and falls back to a non-JIT version, which works fine.
