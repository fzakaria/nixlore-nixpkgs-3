From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Print a real hash in paths-from-graph printRegistration
Date: Fri, 12 Aug 2016 14:02:24 +0000
Message-ID: <17697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17697
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we [have](https://github.com/NixOS/nixpkgs/blob/2045b40b1061f24e9a51e1f312c9d9e131b8b43b/pkgs/build-support/kernel/paths-from-graph.pl#L73):

> print "0000000000000000000000000000000000000000000000000000000000000000\n"; # !!! fix

in `paths-from-graph.pl`. This breaks the tests for NixOS/nix#1027, because the new path copy code does hash checking. We should store the real hash there.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17697
