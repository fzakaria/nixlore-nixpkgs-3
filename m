From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wiseunpacker: 3.1.0 -> 3.1.1
Date: Mon, 21 Dec 2026 07:44:05 +0000
Message-ID: <605370.patch.a2691870ddef@nixpkgs.nixlore.dev>
In-Reply-To: <605370@nixpkgs.nixlore.dev>
References: <605370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605370/commits/a2691870ddef97788edb4757dfc769021fc547c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wiseunpacker/deps.json   | 42 +++++++++++++++---------
 pkgs/by-name/wi/wiseunpacker/package.nix |  4 +--
 2 files changed, 28 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/wi/wiseunpacker/deps.json b/pkgs/by-name/wi/wiseunpacker/deps.json
index 0c2e041a86a6..4340f6b735a3 100644
--- a/pkgs/by-name/wi/wiseunpacker/deps.json
+++ b/pkgs/by-name/wi/wiseunpacker/deps.json
@@ -5,9 +5,9 @@
     "hash": "sha256-ZDgpdZQdFjmjyd17MUdFN7W1yL/TCiulNcjnn+PUS4Y="
   },
   {
-    "pname": "BouncyCastle.NetCore",
-    "version": "2.2.1",
-    "hash": "sha256-JZF/KqpEZWsHkqV/Ma9VH/eqT7Crz4ajh624PCRiCZQ="
+    "pname": "BouncyCastle.Cryptography",
+    "version": "2.7.0",
+    "hash": "sha256-8JH/zKtNA5k+Zgus4ndlmnne4JcvVNfx9L1G1oCWYkE="
   },
   {
     "pname": "GrindCore",
@@ -19,34 +19,44 @@
     "version": "0.50.8",
     "hash": "sha256-oUxCpiOp3HP3opWOzcvZhuG9aBzsUal1yzA4XjaZAtU="
   },
-  {
-    "pname": "Newtonsoft.Json",
-    "version": "13.0.4",
-    "hash": "sha256-8JCB1FdAW681qXP6DFDWvycu1oPyVoxaYgpJ2pUvZSk="
-  },
   {
     "pname": "SabreTools.CommandLine",
-    "version": "1.6.0",
-    "hash": "sha256-04VstSCnhKI5c8HRC2Iz2jYYCaqXMFnBcrAJuOUuO3Y="
+    "version": "1.7.0",
+    "hash": "sha256-Sd9lH0BJJ+5gmeyRktYajtEMoMypC1VMdhIRR4j4j2I="
   },
   {
     "pname": "SabreTools.Hashing",
-    "version": "2.2.0",
-    "hash": "sha256-EpGPG8wWWH+cKoJ6iLgJ2yA8ztnt2uIQzymBv9yQv/4="
+    "version": "2.3.0",
+    "hash": "sha256-jnVTJlXjQG0M6owgvLLIZSptvPlzhDxUOYfQ2Hdk0MI="
   },
   {
     "pname": "SabreTools.IO",
-    "version": "2.4.0",
-    "hash": "sha256-xG40ubgXLhFrqFDeDfaUU3aIrkwJncHL/rC/pdODp+c="
+    "version": "2.6.0",
+    "hash": "sha256-TSUkR0qYTKEWWnYFWuHPoORFvKFRunrLs4PFsKg1q08="
   },
   {
     "pname": "SabreTools.Serialization",
-    "version": "3.3.0",
-    "hash": "sha256-Y0kVti0n9xzdekSMGAwATkgSIN4dYX2ZiJMXl6gXdqA="
+    "version": "3.4.0",
+    "hash": "sha256-B9hwMJWM4GIYlL7ugD9vtZESjca+3urwXsGy8/TO1Ac="
   },
   {
     "pname": "System.IO.Hashing",
     "version": "11.0.0",
     "hash": "sha256-Af3vFimAmfT/MwFhFW616SRvjUdq/ZuwOUv8NKk3+qg="
+  },
+  {
+    "pname": "System.IO.Pipelines",
+    "version": "11.0.1",
+    "hash": "sha256-5RbA4bMe36gqoFbsEllBufSYHU6gcPcgVUJ8luluvVI="
+  },
+  {
+    "pname": "System.Text.Encodings.Web",
+    "version": "11.0.1",
+    "hash": "sha256-KzYZWrNBJK7eTdOKo5SMraGSJfjixqyRvRIX+HHzJEw="
+  },
+  {
+    "pname": "System.Text.Json",
+    "version": "11.0.1",
+    "hash": "sha256-PNinyFe8qRWNXDly6EN4hyhFeSbfXQcOxNS6p2ssQRY="
   }
 ]
diff --git a/pkgs/by-name/wi/wiseunpacker/package.nix b/pkgs/by-name/wi/wiseunpacker/package.nix
index 983d102ac6f1..d84022b52169 100644
--- a/pkgs/by-name/wi/wiseunpacker/package.nix
+++ b/pkgs/by-name/wi/wiseunpacker/package.nix
@@ -8,7 +8,7 @@
 
 buildDotnetModule (finalAttrs: {
   pname = "wiseunpacker";
-  version = "3.1.0";
+  version = "3.1.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -17,7 +17,7 @@ buildDotnetModule (finalAttrs: {
     owner = "mnadareski";
     repo = "WiseUnpacker";
     tag = finalAttrs.version;
-    hash = "sha256-7TKXGI3XO4oLIZCD21xOpxD5bZKiI6Qk+pyLdzo+kQ8=";
+    hash = "sha256-KRGZWdK35IC6IWutwwLSlqaAQs2D+RBP5xQSvkkD7d8=";
   };
 
   dotnet-sdk = dotnetCorePackages.sdk_10_0;
