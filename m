From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openssh: Use the default privilege separation dir (/var/empty)
Date: Thu, 14 Jul 2016 19:09:11 +0000
Message-ID: <16966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16966
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If running NixOS inside a container where the host's root-owned files
and directories have been mapped to some other uid (like nobody), the
ssh daemon fails to start, producing this error message:

```
fatal: /nix/store/...-openssh-7.2p2/empty must be owned by root and not group or world-writable.
```

The reason for this is that when openssh is built, we explicitly set
`--with-privsep-path=$out/empty`. This commit removes that flag which
causes the default directory `/var/empty` to be used instead. Since NixOS'
activation script correctly sets up that directory, the ssh daemon now
also works within containers that have a non-root-owned nix store.

@edolstra I realise it's almost ten years ago now, but do you remember the reason for adding `--with-privsep-path=$out/empty` in https://github.com/NixOS/nixpkgs/commit/e09f8061b78ba4276de1b5f07825b44ac70fda3f#diff-7549192c447e957daffa20c6382448e8R29?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16966
base-commit: c1a600e8dfd5b114ec19a7b5699985f87691651b
