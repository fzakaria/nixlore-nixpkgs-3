From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cc-wrapper around clang doesn't suppress default search paths
Date: Thu, 05 Feb 2015 03:12:52 +0000
Message-ID: <6164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6164
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like gcc actually gets patched to suppress search paths. Back when we had clang-wrapper, it passed in `--sysroot=/var/empty` instead. During the merger, we lost the `/var/empty` but didn't gain the source patch.

Not sure what the best solution is here. Do we patch clang (now we have to maintain patched code), or do we add some sort of standard search path suppression to cc-wrapper?

/cc @edolstra @shlevy @gridaphobe @jwiegley @joelteon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6164
