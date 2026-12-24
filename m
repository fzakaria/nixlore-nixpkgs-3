From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] pnpm_11: mark as vulnerable
Date: Thu, 24 Dec 2026 15:59:03 +0000
Message-ID: <606962.patch.3daedca24ea9@nixpkgs.nixlore.dev>
In-Reply-To: <606962@nixpkgs.nixlore.dev>
References: <606962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606962/commits/3daedca24ea91120ace44c0603226c50dcfc33b8
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224155903.tw8sNSX4KJTwIdKPRxCK8-rbspDNfzjSb0XCbzOlT-U@z>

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
