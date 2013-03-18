From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The default gzip of manpages fails for symlinks
Date: Mon, 18 Mar 2013 14:03:34 +0000
Message-ID: <394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the package creates manpages that are symlinks to other manpages, the symlinks won't work if stdenv compressed the regular files with gzip.

Per package, "dontGzipMan = true;" will fix that. But it'd be nice that the stdenv generic builder was fixed for that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/394
