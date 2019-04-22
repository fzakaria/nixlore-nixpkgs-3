From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] kdepim-runtime: disable facebook, fix build
Date: Mon, 22 Apr 2019 18:54:18 +0000
Message-ID: <60035.patch.1443dc6abe21@nixpkgs.nixlore.dev>
In-Reply-To: <60035@nixpkgs.nixlore.dev>
References: <60035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60035/commits/1443dc6abe219c5d92943a2f5705ae0d0af5666d
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kdepim-runtime.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/kde/kdepim-runtime.nix b/pkgs/applications/kde/kdepim-runtime.nix
index 19aba8dcb3af..f56fd0b999ed 100644
--- a/pkgs/applications/kde/kdepim-runtime.nix
+++ b/pkgs/applications/kde/kdepim-runtime.nix
@@ -24,4 +24,9 @@ mkDerivation {
   ];
   # Attempts to build some files before dependencies have been generated
   enableParallelBuilding = false;
+
+  # build failure, not worth fixing, rc anyway
+  postPatch = ''
+    sed -i resources/CMakeLists.txt -e '/facebook/d'
+  '';
 }
