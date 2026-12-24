From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] pnpm_11_latest: init at 11.29.1
Date: Thu, 24 Dec 2026 15:59:02 +0000
Message-ID: <606962.patch.dd51daf43094@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/dd51daf43094dfaf778eb20184d9644b9d072aad
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155902.xmLDy75je_6VjTQDRnkrQJ08Q09DUnKN3mr7023TlOU@z>

This attribute tracks the next pnpm 11 versions which break existing
hashes created by our previous `pnpm_11` package

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix         | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index 7f5df3a33832..c5bebb2cc627 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -53,6 +53,10 @@ let
       version = "11.27.0";
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
     };
+    "11_latest" = {
+      version = "11.29.1";
+      hash = "sha256-gNs8Vqk+kVJo6eD0TPmN9BvoEaABS8Abu5wacy/CEc8=";
+    };
     "12" = {
       version = "12.9.0";
       srcHash = "sha256-lcs9nh9GIKfy5QYabUCj/pIpePAjLeeKBlu4UKm8zgM=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 040c1562741a..635ef0a7d6dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2439,6 +2439,7 @@ with pkgs;
     pnpm_10_34_0
     pnpm_10
     pnpm_11
+    pnpm_11_latest
     pnpm_12
     ;
   pnpm = pnpm_12;
