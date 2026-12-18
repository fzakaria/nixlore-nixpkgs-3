From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.tables: fix Blosc2 filter buffer size
Date: Fri, 18 Dec 2026 23:03:05 +0000
Message-ID: <604439.patch.93fb20c09a8c@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/93fb20c09a8cb33034f1b93dafb79fa4123123e5
X-GitHub-Login: Merded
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
