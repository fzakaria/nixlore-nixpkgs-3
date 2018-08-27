From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] nixos/kubernetes: use the certmgr-selfsigned variant
Date: Mon, 27 Aug 2018 10:45:08 +0000
Message-ID: <45670.patch.63347963707c@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670/commits/63347963707cd07d5c14aa16ad1971504f72a6e7
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/kubernetes/pki.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/cluster/kubernetes/pki.nix b/nixos/modules/services/cluster/kubernetes/pki.nix
index e560bb9b29a0..4587373d519e 100644
--- a/nixos/modules/services/cluster/kubernetes/pki.nix
+++ b/nixos/modules/services/cluster/kubernetes/pki.nix
@@ -200,6 +200,7 @@ in
 
     services.certmgr = {
       enable = true;
+      package = pkgs.certmgr-selfsigned;
       svcManager = "command";
       specs =
         let
