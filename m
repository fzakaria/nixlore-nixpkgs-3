From: =?utf-8?q?Maxime_D=C3=A9n=C3=A8s?= <mail@maximedenes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.spdx: fix build
Date: Tue, 27 Mar 2018 11:30:29 +0000
Message-ID: <37910.patch.a1e8bd39a56e@nixpkgs.nixlore.dev>
In-Reply-To: <37910@nixpkgs.nixlore.dev>
References: <37910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37910/commits/a1e8bd39a56e1e801b8420fc2f1e73851d1ddf41
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We disable tests which depend on old tasty (< 0.12).
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d7ef3a4c11c1..1bc1ffbaf131 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1015,4 +1015,8 @@ self: super: {
   # https://github.com/haskell-hvr/resolv/issues/1
   resolv = dontCheck super.resolv;
 
+  # spdx 0.2.2.0 needs older tasty
+  # was fixed in spdx master (4288df6e4b7840eb94d825dcd446b42fef25ef56)
+  spdx = dontCheck super.spdx;
+
 }
