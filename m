From: "bencahill" <bencahill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rmlint: Install to /bin, not /usr/bin
Date: Fri, 28 Jun 2013 21:51:36 +0000
Message-ID: <688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/688
X-GitHub-Login: bencahill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered that after installing rmlint, I couldn't run it. This was because it was installed to /usr/bin (inside its Nix store path), and that was not in my path. After a quick search through /nix/store, I discovered that no other packages (at least of the ones I have installed) have a /usr/bin either, so this must not be good.

This commit fixes the problem by changing rmlint to install in /bin. I had to use preConfigure because rmlint's Makefile doesn't support PREFIX.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/688
base-commit: 4278f778b4bbbfe7862a74ae021bc84a68388d2a
