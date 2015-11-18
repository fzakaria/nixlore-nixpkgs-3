From: "mcmtroffaes" <mcmtroffaes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bzip2: use autoconf patch and remove in-house patching
Date: Wed, 18 Nov 2015 16:53:15 +0000
Message-ID: <11127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11127
X-GitHub-Login: mcmtroffaes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replaces #10820; alternative to #11126.

In addition to #11126, this patch uses the autoconf infrastructure not only for the cross build, but also for the native build, allowing most of the hacks to be removed and thereby resulting in a simpler nix expression. This will obviously cause a large mass rebuild.

This patch is obviously a lot more risky, as a lot of core tools depend on native bzip2.

cc @aszlig @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11127
base-commit: baf30718ca5415dcd44767c3046a30d500a7ceb5
