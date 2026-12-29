From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/35] rubyPackages.syntax_tree: fix meta.mainProgram
Date: Tue, 29 Dec 2026 04:56:29 +0000
Message-ID: <608806.patch.d6ff6ed917f9@nixpkgs.nixlore.dev>
In-Reply-To: <608806@nixpkgs.nixlore.dev>
References: <608806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608806/commits/d6ff6ed917f9ae6346333bcffe8d67fce8446392
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/development/ruby-modules/gem-config/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 92a37fb2f134..6eedd17a9122 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -1360,6 +1360,10 @@ in
     buildInputs = [ bashNonInteractive ];
   };
 
+  syntax_tree = attrs: {
+    meta.mainProgram = "stree";
+  };
+
   syntax_tree-rbs = attrs: {
     buildInputs = [ bashNonInteractive ];
   };
