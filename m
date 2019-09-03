From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/81] nix-doc-tools: Make preBuild optional
Date: Tue, 03 Sep 2019 17:42:41 +0000
Message-ID: <68020.patch.860371ef5f7f@nixpkgs.nixlore.dev>
In-Reply-To: <68020@nixpkgs.nixlore.dev>
References: <68020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68020/commits/860371ef5f7f8dd70424cc575c3d09fc1740c190
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/nix-doc-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/nix-doc-tools/default.nix b/pkgs/tools/misc/nix-doc-tools/default.nix
index 5f343c422bdc..1732d5ea299d 100644
--- a/pkgs/tools/misc/nix-doc-tools/default.nix
+++ b/pkgs/tools/misc/nix-doc-tools/default.nix
@@ -6,7 +6,7 @@
   , root-file-name ? "manual.xml"
   , combined-file-name ? "manual-full.xml"
   , nativeBuildInputs ? []
-  , preBuild ? ""
+  , preBuild ? ":"
   , nix-shell ? false
 }:
 let
