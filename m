From: "RTUnreal" <unreal@rtinf.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] influxdb2: (finaly) deprecate combined pkg
Date: Tue, 22 Dec 2026 23:19:03 +0000
Message-ID: <606199.patch.4fa813381e3f@nixpkgs.nixlore.dev>
In-Reply-To: <606199@nixpkgs.nixlore.dev>
References: <606199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606199/commits/4fa813381e3fa716f62081ca645ca6a326fb1e19
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/influxdb2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/in/influxdb2/package.nix b/pkgs/by-name/in/influxdb2/package.nix
index f58b4bc7d3fa..c8de0bdd9676 100644
--- a/pkgs/by-name/in/influxdb2/package.nix
+++ b/pkgs/by-name/in/influxdb2/package.nix
@@ -13,4 +13,7 @@ buildEnv {
     influxdb2-server
     influxdb2-cli
   ];
+  meta.problems.removal = {
+    message = "`influxdb2` combined package has been deprecated. Users should switch to seperated `influxdb2-server` and `influxdb2-cli` packages";
+  };
 }
