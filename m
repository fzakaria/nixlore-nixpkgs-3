From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tables: fix Blosc2 filter buffer size
Date: Fri, 25 Dec 2026 22:35:02 +0000
Message-ID: <607424.patch.0e956204c895@nixpkgs.nixlore.dev>
In-Reply-To: <607424@nixpkgs.nixlore.dev>
References: <607424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607424/commits/0e956204c895564bda3fae70c072da526e8f0bdb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply upstream Blosc2 filter buffer-size fix.

Assisted-by: Devin SWE-2.1
---
 pkgs/development/python-modules/tables/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
index a52a8caf005c..af5a96683a6c 100644
--- a/pkgs/development/python-modules/tables/default.nix
+++ b/pkgs/development/python-modules/tables/default.nix
@@ -51,6 +51,13 @@ buildPythonPackage (finalAttrs: {
       includes = [ "hdf5-blosc2/src/blosc2_filter.c" ];
       hash = "sha256-TgUWNuTHZucI2skqPZY/JMumT4m3fePWyGP7oLn2ukI=";
     })
+    # included in next release
+    (fetchpatch {
+      name = "blosc2-filter-buffer-size.patch";
+      url = "https://github.com/PyTables/PyTables/commit/ff91a0d31b3906f3b9001dfb822c33eca7d575b0.patch";
+      includes = [ "hdf5-blosc2/src/blosc2_filter.c" ];
+      hash = "sha256-Ks5lBVo3rKMiU5yAfVG2e4yXfH7XJpk1dKJ1zDXykdg=";
+    })
   ];
 
   build-system = [
