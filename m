From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] renode-unstable: 1.17.0-unstable-2026-10-12 -> 1.17.1-unstable-2026-12-23
Date: Fri, 11 Dec 2026 01:45:31 +0000
Message-ID: <600583.patch.c567883c347e@nixpkgs.nixlore.dev>
In-Reply-To: <600583@nixpkgs.nixlore.dev>
References: <600583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600583/commits/c567883c347e5983327228659fde8772e8edbc08
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bring the source build past the 2026-12-10 snapshot that
renode-unstable-bin shipped, so the alias does not move its users to an
older snapshot.

This snapshot also adds the Miscellaneous.STM32C5_RCC model, which
renode-dts2repl 0-unstable-2026-12-22 uses for STM32C5 platforms.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/re/renode-unstable/deps.json   | 65 +++++++--------------
 pkgs/by-name/re/renode-unstable/package.nix |  6 +-
 2 files changed, 23 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/re/renode-unstable/deps.json b/pkgs/by-name/re/renode-unstable/deps.json
index 69cc1f46da0e..2a0ed31d2975 100644
--- a/pkgs/by-name/re/renode-unstable/deps.json
+++ b/pkgs/by-name/re/renode-unstable/deps.json
@@ -14,6 +14,11 @@
     "version": "3.24.24.95",
     "hash": "sha256-ycdgmQyQ1uSshI/9uMaqn5OBxRF8RADf4Tn/TptE2BU="
   },
+  {
+    "pname": "DbcParserLib",
+    "version": "1.8.0",
+    "hash": "sha256-H/xrooXp6l629GXEOBAilb6ju576PstHyY6wZluLKb4="
+  },
   {
     "pname": "DynamicLanguageRuntime",
     "version": "1.3.5",
@@ -134,15 +139,10 @@
     "version": "3.9.0",
     "hash": "sha256-Zzi/rXQA8BDJbUn9kKR7GB8dB7iwA1qlPnEkh8NMecU="
   },
-  {
-    "pname": "Microsoft.CSharp",
-    "version": "4.7.0",
-    "hash": "sha256-Enknv2RsFF68lEPdrf5M+BpV1kHoLTVRApKUwuk/pj0="
-  },
   {
     "pname": "Microsoft.Extensions.ObjectPool",
-    "version": "5.0.10",
-    "hash": "sha256-tAjiU3w0hdPAGUitszxZ6jtEilRn977MY7N5eZMx0x0="
+    "version": "10.0.0",
+    "hash": "sha256-/9kfhdfvtM5YxRXIQ35NrUJfslXYqSRl83xgwi5tCWA="
   },
   {
     "pname": "Microsoft.NETCore.Platforms",
@@ -176,8 +176,8 @@
   },
   {
     "pname": "NetMQ",
-    "version": "4.0.1.12",
-    "hash": "sha256-O38SQuMRpTCz3YScEu0T9jw9DrVeQW5pAeHexYyooH8="
+    "version": "4.0.4.5",
+    "hash": "sha256-ix+2KC0qrALORotsxZ4di/HxooqyWoUndWgFvMu/xbM="
   },
   {
     "pname": "NETStandard.Library",
@@ -389,11 +389,6 @@
     "version": "4.3.0",
     "hash": "sha256-gVOv1SK6Ape0FQhCVlNOd9cvQKBvMxRX9K0JPVi8w0Y="
   },
-  {
-    "pname": "System.Drawing.Common",
-    "version": "5.0.0",
-    "hash": "sha256-8PgFBZ3Agd+UI9IMxr4fRIW8IA1hqCl15nqlLTJETzk="
-  },
   {
     "pname": "System.Drawing.Common",
     "version": "5.0.3",
@@ -439,11 +434,6 @@
     "version": "4.3.0",
     "hash": "sha256-gtmRkWP2Kwr3nHtDh0yYtce38z1wrGzb6fjm4v8wN6Q="
   },
-  {
-    "pname": "System.Private.ServiceModel",
-    "version": "4.9.0",
-    "hash": "sha256-AbJKAZzZDxKVXm5761XE+nhlkiDqX9eb6+Y9d4Hq+4Q="
-  },
   {
     "pname": "System.Private.Uri",
     "version": "4.3.0",
@@ -464,21 +454,11 @@
     "version": "4.3.0",
     "hash": "sha256-mKRknEHNls4gkRwrEgi39B+vSaAz/Gt3IALtS98xNnA="
   },
-  {
-    "pname": "System.Reflection.Emit.ILGeneration",
-    "version": "4.7.0",
-    "hash": "sha256-GUnQeGo/DtvZVQpFnESGq7lJcjB30/KnDY7Kd2G/ElE="
-  },
   {
     "pname": "System.Reflection.Emit.Lightweight",
     "version": "4.3.0",
     "hash": "sha256-rKx4a9yZKcajloSZHr4CKTVJ6Vjh95ni+zszPxWjh2I="
   },
-  {
-    "pname": "System.Reflection.Emit.Lightweight",
-    "version": "4.7.0",
-    "hash": "sha256-V0Wz/UUoNIHdTGS9e1TR89u58zJjo/wPUWw6VaVyclU="
-  },
   {
     "pname": "System.Reflection.Extensions",
     "version": "4.3.0",
@@ -531,28 +511,28 @@
   },
   {
     "pname": "System.Security.Cryptography.Pkcs",
-    "version": "5.0.0",
-    "hash": "sha256-kq/tvYQSa24mKSvikFK2fKUAnexSL4PO4LkPppqtYkE="
+    "version": "10.0.13",
+    "hash": "sha256-VO0kV46tNLW1DSWQhCQ0MvEXM+J1S4sZbnmdNBjTBKc="
   },
   {
     "pname": "System.Security.Cryptography.Xml",
-    "version": "5.0.0",
-    "hash": "sha256-0LyU7KmpFRFZFCugAgDnp93Unw3rL4hFSqx6GNqov9o="
+    "version": "10.0.0",
+    "hash": "sha256-wL+n5MxeUyWdyoR69/itd1d6P/AA3O5URROTyASGM+I="
   },
   {
-    "pname": "System.Security.Permissions",
-    "version": "4.4.0",
-    "hash": "sha256-P3U50uTv0HF5uOZVoVEARyBDTyG3+Ilm9t2Ko6KVf7w="
+    "pname": "System.Security.Cryptography.Xml",
+    "version": "10.0.13",
+    "hash": "sha256-bsMey8n1EQLZ+3/w6WB652mb8gMpmkcCox1SczIqTok="
   },
   {
     "pname": "System.Security.Permissions",
-    "version": "5.0.0",
-    "hash": "sha256-BI1Js3L4R32UkKOLMTAVpXzGlQ27m+oaYHSV3J+iQfc="
+    "version": "4.4.0",
+    "hash": "sha256-P3U50uTv0HF5uOZVoVEARyBDTyG3+Ilm9t2Ko6KVf7w="
   },
   {
     "pname": "System.ServiceModel.Primitives",
-    "version": "4.9.0",
-    "hash": "sha256-DguxLLRrYNn99rYxCGIljZTdZqrVC+VxJNahkFUy9NM="
+    "version": "10.0.652802",
+    "hash": "sha256-HeTZi2oJJkq9GpfAYBp8gA0cLZiKmFJ6/sjtqvXjCCI="
   },
   {
     "pname": "System.Text.Encoding",
@@ -578,10 +558,5 @@
     "pname": "System.Threading.Tasks.Extensions",
     "version": "4.5.4",
     "hash": "sha256-owSpY8wHlsUXn5xrfYAiu847L6fAKethlvYx97Ri1ng="
-  },
-  {
-    "pname": "System.Windows.Extensions",
-    "version": "5.0.0",
-    "hash": "sha256-fzWnaRBCDuoq3hQsGIi0PvCEJN7yGaaJvlU6pq4052A="
   }
 ]
diff --git a/pkgs/by-name/re/renode-unstable/package.nix b/pkgs/by-name/re/renode-unstable/package.nix
index 3f4fb77237cd..c5e208c56e40 100644
--- a/pkgs/by-name/re/renode-unstable/package.nix
+++ b/pkgs/by-name/re/renode-unstable/package.nix
@@ -12,13 +12,13 @@ in
 renode.overrideAttrs (
   finalAttrs: old: {
     pname = "renode-unstable";
-    version = "1.17.0-unstable-2026-10-12";
+    version = "1.17.1-unstable-2026-12-23";
 
     src = fetchFromGitHub {
       owner = "renode";
       repo = "renode";
-      rev = "59f8f5d0b1efdbacf1800dbef55fc1959c9a4cc8";
-      hash = "sha256-XllgBdr2Aqq+SU5mYf6LhELNpHVM1JrkeWL6kQy0x0g=";
+      rev = "55dd4736f080954593529ba3205814b7055b65dd";
+      hash = "sha256-P+9MagmA86GTiMJFSoQa50Dp2Oz4jRaQRcmFfaHsdTA=";
       fetchSubmodules = true;
     };
 
