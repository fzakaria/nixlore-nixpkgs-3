From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pnpm_11: markas vulnerable
Date: Thu, 24 Dec 2026 15:59:03 +0000
Message-ID: <606962.patch.70b675c14700@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/70b675c14700b54292ad5592a3aec0355b6a2314
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/development/tools/pnpm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index c5bebb2cc627..ae9bb491ae7b 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -52,6 +52,10 @@ let
     "11" = {
       version = "11.27.0";
       hash = "sha256-QKMlFaJVB/jyJt+74lOA4vBTlEwuzGTAwcuYtBy7ke8=";
+      knownVulnerabilities = [
+        "CVE-2026-151531; Patched version available under pnpm_11_latest"
+        "CVE-2026-151532; Patched version available under pnpm_11_latest"
+      ];
     };
     "11_latest" = {
       version = "11.29.1";
