From: "Izorkin" <Izorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nginxModules.upstream-tarantool: init at v2.7
Date: Fri, 27 Jul 2018 18:50:36 +0000
Message-ID: <44161.patch.07e7966d3b88@nixpkgs.nixlore.dev>
In-Reply-To: <44161@nixpkgs.nixlore.dev>
References: <44161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44161/commits/07e7966d3b889d4c95a26491735ecfadb27b49ab
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 0b8d4f622250..9f2cd319f0e7 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -224,6 +224,16 @@
     };
   };
 
+  upstream-tarantool = {
+    src = fetchFromGitHub {
+      owner = "tarantool";
+      repo = "nginx_upstream_module";
+      rev = "v2.7";
+      sha256 = "05dwj0caj910p7kan2qjvm6x2x601igryhny2xzr47hhsk5q1cnx";
+    };
+    inputs = [ pkgs.msgpuck.dev pkgs.yajl ];
+  };
+
   vts = {
     src = fetchFromGitHub {
       owner = "vozlt";
