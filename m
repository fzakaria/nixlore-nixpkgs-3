From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Revert "libvirt: 4.5.0 -> 4.6.0" and attempted fixes
Date: Tue, 21 Aug 2018 20:19:45 +0000
Message-ID: <45440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45440
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Libvirt 4.6.0 is broken (runtime errors). The cause seems to be a migration from yajl to jansson for JSON support. Upstream has reverted this after 4.6.0. Instead of applying a large number of patches, 
let's revert to libvirt 4.5.0 (which worked fine) and wait for the next upstream release.

This reverts the version bump and some unsuccessful attempts to fix it.

See also discussion  in #45409 . 

###### Things done

Built on NixOS.

---

cc @volth @LnL7 @fpletz @pikajude @VShell

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45440
base-commit: 28e51c7ceac1c3df219dbf8388bf122f817459b7
