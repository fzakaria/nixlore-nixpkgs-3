From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 15:06:55 +0000
Message-ID: <79115.c583855451@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583855451
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>In the case of ghostscript, if vulnerabilities occur, CVEs get assigned and things {usually,hopefully} get addressed.

I am pretty convinced by now that the way they get addressed doesn't help much, and the speed of opening CVEs is primarily limited by people being bored by ghostscript by now.

Also, ghostscript is pretty convenient in some specific workflows handling only trusted data.

Also, a lot of installations of ghostscript use it for untrusted data without proper sandboxing. Bad idea.

As I do not know if at some point points 1 and 3 become commonly accepted in Nixpkgs (and threaten the use case of point 2), I do want a general-case definition of the policy.

>A browser, due to its nature, gets exposed to more untrusted things from the internet (so it's much more critical), and these firefox versions are clearly abandoned upstream, so there's not much hope these issues get fixed. I wouldn't consider a browser a "primarily local-only" application, so you're basically constantly vulnerable - which is why things like that don't belong into nixpkgs.

Chromium we ship is also constantly vulnerable, although access to the exploits is not completely free-of-charge yet. 

There are actually quite a few localnet-only tasks (and even localhost-only tasks) that are indeed best done by specific versions of browsers…
