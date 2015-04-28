From: "Kayo Phoenix" <kayo@illumium.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Added PHP Redis pecl extension
Date: Tue, 28 Apr 2015 13:12:46 +0000
Message-ID: <7616.patch.841cac78a1e9@nixpkgs.nixlore.dev>
In-Reply-To: <7616@nixpkgs.nixlore.dev>
References: <7616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7616/commits/841cac78a1e9f22480173fe396067845fda70aa2
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index ab5057010a3f..ed4022e7398a 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -78,4 +78,10 @@ let self = with self; {
 
     buildInputs = [ pkgs.m4 ];
   };
+
+  redis = buildPecl {
+    name = "redis-2.2.7";
+
+    sha256 = "00n9dpk9ak0bl35sbcd3msr78sijrxdlb727nhg7f2g7swf37rcm";
+  };
 }; in self
