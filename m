From: "nicknb" <nicknb@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teamspeak6-client: 6.0.0-beta5.2 -> 6.0.0-beta5.3, fetch from Internet Archive
Date: Sat, 12 Dec 2026 14:28:40 +0000
Message-ID: <601375.patch.34fbab648de2@nixpkgs.nixlore.dev>
In-Reply-To: <601375@nixpkgs.nixlore.dev>
References: <601375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601375/commits/34fbab648de2d1540a56b1433c31558283cd5a82
X-GitHub-Login: fk29g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212142840.5EUeERA76VIxTxRmGdOzsdCrArZVcCE2_G6XxDGZScY@z>

Upstream likes to delete old versions from their download server quickly
after a new one is released.
---
 pkgs/by-name/te/teamspeak6-client/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 8334233223e0..750f6bee5768 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -36,11 +36,12 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "teamspeak6-client";
-  version = "6.0.0-beta5.2";
+  version = "6.0.0-beta5.3";
 
   src = fetchurl {
-    url = "https://files.teamspeak-services.com/pre_releases/client/${finalAttrs.version}/teamspeak-client.tar.xz";
-    hash = "sha256-QsxGxjH8K6poZ2L9yeixWX93RvpKSwR14bgzLIxX3S8=";
+    # Upstream deletes old versions from their download server very quickly.
+    url = "https://web.archive.org/web/20261212135413/https://files.teamspeak-services.com/pre_releases/client/6.0.0-beta5.3/teamspeak-client.tar.xz";
+    hash = "sha256-huSjPe8suSKbhvvaNLsRKYVfu76YcM6oIUGZFL83jTU=";
   };
 
   sourceRoot = ".";
