From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The tarball job doesn't fit memory anymore
Date: Wed, 04 Jul 2018 11:12:24 +0000
Message-ID: <43015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43015
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [tarball job](https://hydra.nixos.org/job/nixos/unstable-small/nixpkgs.tarball) fails, reproducibly:
```
...
checking eval-release.nix
Too many heap sections: Increase MAXHINCR or MAX_HEAP_SECTS
```

This now blocks `unstable` and `unstable-small` channels.  I assume we've just been increasing demands slowly until hitting a threshold; it's possible there was some particular change doing a little larger increase, but I expect we need something better than just reverting such a change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43015
