From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma: 3.20.1 -> 3.20.3
Date: Tue, 15 Dec 2026 12:38:59 +0000
Message-ID: <602753.patch.00fbf8d947d8@nixpkgs.nixlore.dev>
In-Reply-To: <602753@nixpkgs.nixlore.dev>
References: <602753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602753/commits/00fbf8d947d8d6ab8e78a732613e60d109989fbb
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security release that contains fixes regarding LDAP authentication.

Tested and deployed on sisyphus.gay.

See also: https://akkoma.dev/AkkomaGang/akkoma/compare/v3.20.1...v3.20.3
---
 pkgs/by-name/ak/akkoma/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index 823ec7f4d8a2..f1d0f3369cd4 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -20,14 +20,14 @@ let
 in
 beamPackages.mixRelease (finalAttrs: {
   pname = "akkoma";
-  version = "3.20.1";
+  version = "3.20.3";
 
   src = fetchFromGitea {
     domain = "akkoma.dev";
     owner = "AkkomaGang";
     repo = "akkoma";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wdmEIhP4CzJQYH4UwUiQTEK4B8gPpkxYNMgCsKRGeZo=";
+    hash = "sha256-KhtmyX1RYUYIZYVuMMTwfjZx+7JneS0xXRmTNZijH+g=";
 
     # upstream repository archive fetching is broken
     forceFetchGit = true;
