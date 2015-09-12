From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos manual: local version references online links (github)
Date: Sat, 12 Sep 2015 11:26:34 +0000
Message-ID: <9820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9820
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**EDIT: now see https://github.com/NixOS/nixpkgs/issues/9820#issuecomment-139850971 only.**

```
> nix-build nixos/release.nix -A manual.x86_64-linux
```

This creates the (offline) manual in a store path, but the links _in_ the docs lead to
1. an _online_ location
2. an _nonexisting_ location (e.g. https://github.com/NixOS/nixpkgs/blob/gfedcba/nixos/modules/services/misc/zookeeper.nix)

The solution is kind of meta, and I’m not sure how to make that work:
You need to put the nixpkgs _that are evaluated_ to create the documentation into a store path and link that from the created documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9820
