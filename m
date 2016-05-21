From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unbound service: do not initialize root cert when enableRootTrustAnchor is false
Date: Sat, 21 May 2016 20:17:59 +0000
Message-ID: <15605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15605
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enableRootTrustAnchor is set to false, there is really no point in
initializing the root key before starting unbound.

Furthermore it seemed to me as if initializing the root cert fails when there is no network connection available when unbound is started. At least the nixos-test for my server failed to start unbound. (The VMs of nixos test mechanism have no connection to the outside.)

I think this should also be ported to master.

cc @fpletz

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15605
base-commit: e2deaf77c18d23f4877dc3e8b8cd8c9df4fa7cc3
