From: "kruziikrel13" <dev@michaelpetersen.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grayjay: 21 -> 29
Date: Thu, 03 Dec 2026 06:17:57 +0000
Message-ID: <596925.patch.396dd7f4eec7@nixpkgs.nixlore.dev>
In-Reply-To: <596925@nixpkgs.nixlore.dev>
References: <596925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596925/commits/396dd7f4eec7a4327b08db22085a79c3c4c23cbb
X-GitHub-Login: Kruziikrel13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grayjay/deps.json   | 4 ++--
 pkgs/by-name/gr/grayjay/package.nix | 8 ++++----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/gr/grayjay/deps.json b/pkgs/by-name/gr/grayjay/deps.json
index 3c835bc2e51a..1785393218ce 100644
--- a/pkgs/by-name/gr/grayjay/deps.json
+++ b/pkgs/by-name/gr/grayjay/deps.json
@@ -236,8 +236,8 @@
   },
   {
     "pname": "runtime.linux-arm64.Microsoft.DotNet.ILCompiler",
-    "version": "8.0.33",
-    "hash": "sha256-Nqn16qXGa1LABaBTvTJKRQpedPPlFt4QFdakMVSQE90="
+    "version": "8.0.34",
+    "hash": "sha256-Uj69+1Jyp1460myFEVCR5OoBi1IIyzunV1L3ngsmBFY="
   },
   {
     "pname": "runtime.native.System",
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 49f9a224bc1f..485f58741b0b 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -48,20 +48,20 @@
   unzip,
 }:
 let
-  version = "21";
-  justcefVersion = "22";
+  version = "29";
+  justcefVersion = "25";
   src = fetchFromGitLab {
     domain = "gitlab.futo.org";
     owner = "videostreaming";
     repo = "Grayjay.Desktop";
     tag = version;
-    hash = "sha256-R1OzQdoA2w9sl/PDXeahy8HsuzO60fIU4Pq3pqIGmXU=";
+    hash = "sha256-Lr/GF2rwUXsltRRMibiJpbNb8jwJCmFnZ2TMDQT5fl0=";
     fetchSubmodules = true;
     fetchLFS = true;
   };
   justcefNative = fetchurl {
     url = "https://static.grayjay.app/justcef/${justcefVersion}/JustCefNative-linux-x64.zip";
-    hash = "sha256-Ehv4JoF/KOn5TM9p8ZrWdre+wblDIoEp0/PXFl56q5s=";
+    hash = "sha256-6TH5qd5t8o0Vyh+FFvicyfPu4svsw1TzElKKSjDMUks=";
   };
   getLibrary =
     pkg: libnm:
