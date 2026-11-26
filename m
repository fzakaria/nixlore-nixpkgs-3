From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] powerdns-admin: 2026.08.1 -> 2026.11.3
Date: Thu, 26 Nov 2026 14:41:11 +0000
Message-ID: <593662.patch.980b9e348550@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/980b9e348550b1256ddcf3a4749f33e3f4d91563
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144111.tUNPJLNFfeK8BXtuee0_MZPlSauHu7ktGPdpGAVNsH4@z>

---
 pkgs/by-name/po/powerdns-admin/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/po/powerdns-admin/package.nix b/pkgs/by-name/po/powerdns-admin/package.nix
index 88b025b4f043..3f63c7ce9895 100644
--- a/pkgs/by-name/po/powerdns-admin/package.nix
+++ b/pkgs/by-name/po/powerdns-admin/package.nix
@@ -11,12 +11,12 @@
 
 let
   pname = "powerdns-admin";
-  version = "2026.08.1";
+  version = "2026.11.3";
   src = fetchFromGitHub {
     owner = "PowerDNS-Admin";
     repo = "PowerDNS-Admin";
     tag = "v${version}";
-    hash = "sha256-henbXspZfO8n0V0v63/7nOO5s01f5c7QMtcseeBFKVY=";
+    hash = "sha256-y/330O0AwHdbBK1bZQ3LbarLPgy932Bn0Qm0oL5tZBw=";
   };
 
   inherit (yarn-berry_4-fetcher) fetchYarnBerryDeps yarnBerryConfigHook;
@@ -97,6 +97,7 @@ let
         mv node_modules powerdnsadmin/static/node_modules
       fi
 
+      PDA_ALLOW_INSECURE_SECRETS=1 \
       SESSION_TYPE=filesystem \
       SQLALCHEMY_DATABASE_URI="sqlite:///:memory:" \
       FLASK_APP=./powerdnsadmin/__init__.py \
