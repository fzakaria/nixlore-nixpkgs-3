From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: introduce system.nixosLabel support
Date: Thu, 12 Nov 2015 21:21:45 +0000
Message-ID: <10996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10996
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch introduces an `nixosLabel` option that does all you'd want from secure and cheap to modify `nixosVersion` option (cf. commit messages).

E.g. it allows this:

``` shell
#!/bin/sh
today=`date +%Y%m%d`
branch=`(cd nixpkgs ; git branch 2>/dev/null | sed -n '/^\* / { s|^\* ||; p; }')`
revision=`(cd nixpkgs ; git rev-parse HEAD)`
export NIXOS_LABEL="$today.$branch-${revision:0:7}"
nixos-rebuild switch
```

which would generate actually useful GRUB menu entries (I'd say this is so useful that this piece of code should be integrated into `nixos-rebuild` even, but I'm not sure how one is to marry this with channels).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10996
base-commit: cc51d6bc8777f6946df8219bad40f1b184f7bab5
