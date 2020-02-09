From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 09 Feb 2020 14:42:47 +0000
Message-ID: <79115.c583852909@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583852909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the case of ghostscript, if vulnerabilities occur, CVEs get assigned and things {usually,hopefully} get addressed.

A browser, due to its nature, gets exposed to more untrusted things from the internet (so it's much more critical), and these firefox versions are clearly abandoned upstream, so there's not much hope these issues get fixed. I wouldn't consider a browser a "primarily local-only" application, so you're basically constantly vulnerable - which is why things like that don't belong into nixpkgs.

Honestly, if you have to use these old firefox versions, because you still rely on legacy Add-Ons, with NixOS, it's probably simpler than will most other distros - you can still import expressions from an older nixpkgs, maintain a "patching a binary"-derivation, or maintain the "build-from-source" derivation.

All I'm doing here is improving maintainability of the supported and secure firefox variants, by removing some old cruft not used by 99.9% of the nixpkgs users, and as explained, there are plenty of alternatives to keep using it, if you want to shoot yourself in the foot, or have no choice.
