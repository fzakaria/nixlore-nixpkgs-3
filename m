From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: New OSX changes break pure-darwin dyld
Date: Mon, 24 Aug 2015 21:57:39 +0000
Message-ID: <9432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9432
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any executable built with the `pure-darwin` stdenv will print "Killed: 9" when run; the culprit is our copy of dyld, which I assume is now blacklisted by the security changes Apple has made.

I'll investigate the changes and see if I can get a copy of dyld that works properly, but in the meantime, we can use `/usr/lib/dyld`. Fortunately it has no external dependencies so we don't have to poke more holes in the sandbox.

@copumpkin @jwiegley

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9432
