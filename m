From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GITK without rebuilding all of git.
Date: Wed, 06 May 2015 08:38:53 +0000
Message-ID: <7726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7726
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the git package, it seems the optional features are built always, and optionally pruned in postInstall. Would it be OK then to split the building of git, and post-install hooks into two different derivations? That way, users of the various non-standard combination of flags just end up running the postInstall fixes, not rebuilding all of git?

I'm willing to do the myself, just need to know if this is kosher.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7726
