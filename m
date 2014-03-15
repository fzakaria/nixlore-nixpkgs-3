From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: document why versionedDerivation should not be used
Date: Sat, 15 Mar 2014 04:13:22 +0000
Message-ID: <1957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1957
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following two PRs got rejected for a "policy" which doesn't make sense to me:
https://github.com/NixOS/nixpkgs/pull/1120
https://github.com/NixOS/nixpkgs/pull/487

Especially people like Peter didn't even take the time to document why such very simple usage is that bad.

The argument in both pull requests was "rewrite and resubmit", but even if I had in mind rewriting it I would still not understand in which way. versionedDerivation can be rewritten in multiple ways:
- using overrideDerivation (only overwrtiting src, you're in in much bigger trouble if it happens that a newer version requires one additional build input then)
- duplicating code (thus just copy pasting files) - is bad - because duplication is bad in general (exception is if the derivation gets complex, then splitting it into multiple files does make sense)
- introducing a new "php/cups/.." function which would look like a specialized versionedDerivation function sharing common behavior. Normalization reasons strongly point towards versionedDerivation being the better solution
- speed - versionedDerivation could make nixpkgs evaluation slower - but does merging some attrs really take that much time? If so it would be trivial to document.
  in pkgs/misc/misc.nix (where versionedDerivation is defined).

Thus _make me understand_ why that policy (if it exists at all) does make sense rather than telling me "rewrite" - because then I could have a chance understanding which option to choose - because if I had a choice, I'd reinvent versionedDerivation again. The problem is my lack of understanding - so please help me.

Rather than rejecting pull requests you should think about which policies make sense and document it on the wiki page:

https://nixos.org/wiki/Open_issues:derivation_styles
and reference that page in misc.nix so that people don't come up with the same idea again.

Even if PR's can be rejected is it worth to create issues instead? After all some work has been gone in such solutions - and they all solve "real world problems" such as printing with two older canon printers - rewriting versionedDerivation is trivial - updating cups and testing it takes more time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1957
