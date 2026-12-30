From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresqlPackages.pg_textsearch: 1.6.1 -> 1.7.0
Date: Wed, 30 Dec 2026 04:00:51 +0000
Message-ID: <609264.patch.c2bcc739d843@nixpkgs.nixlore.dev>
In-Reply-To: <609264@nixpkgs.nixlore.dev>
References: <609264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609264/commits/c2bcc739d843fea867953dd634e4b0a23800a5fb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/pg_textsearch.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
index 0fc6bf0da9b4..d0fbf3a89276 100644
--- a/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
+++ b/pkgs/servers/sql/postgresql/ext/pg_textsearch.nix
@@ -8,13 +8,13 @@
 
 postgresqlBuildExtension (finalAttrs: {
   pname = "pg_textsearch";
-  version = "1.6.1";
+  version = "1.7.0";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = "pg_textsearch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QpnZKFMxrmSFaAaLAGPiQ6YeR9/4Iay1Dh2mN4X7SR0=";
+    hash = "sha256-cKdfNePSS1MntabOItsCLARoa7efGBayMb7PyNXE84M=";
   };
 
   passthru.tests.extension = postgresqlTestExtension {
