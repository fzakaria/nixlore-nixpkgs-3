From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/kubernetes: don't enable all alpha feature gates for the test cases
Date: Sun, 16 Dec 2018 12:56:05 +0000
Message-ID: <52365.patch.d2048b0d7edc@nixpkgs.nixlore.dev>
In-Reply-To: <52365@nixpkgs.nixlore.dev>
References: <52365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52365/commits/d2048b0d7edcac82c199c0fb06f0f2359a2bb7ca
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kubernetes/kubernetes-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/kubernetes/kubernetes-common.nix b/nixos/tests/kubernetes/kubernetes-common.nix
index 125c176f1132..87c65b883659 100644
--- a/nixos/tests/kubernetes/kubernetes-common.nix
+++ b/nixos/tests/kubernetes/kubernetes-common.nix
@@ -3,7 +3,6 @@ with pkgs.lib;
 let
   base = {
     inherit roles;
-    featureGates = ["AllAlpha"];
     flannel.enable = true;
     addons.dashboard.enable = true;
 
