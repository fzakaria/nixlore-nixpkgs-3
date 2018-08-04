From: "Izorkin" <Izorkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nginxModules.stream-sts: init at v0.1.1
Date: Sat, 04 Aug 2018 17:56:58 +0000
Message-ID: <44467.patch.9100091f3fc9@nixpkgs.nixlore.dev>
In-Reply-To: <44467@nixpkgs.nixlore.dev>
References: <44467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44467/commits/9100091f3fc94a6431d376e6f3bf4f87fa995acc
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index 864e08beaa6f..351a4c77487b 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -215,6 +215,15 @@
     };
   };
 
+  stream-sts = {
+    src = fetchFromGitHub {
+      owner = "vozlt";
+      repo = "nginx-module-stream-sts";
+      rev = "v0.1.1";
+      sha256 = "1jdj1kik6l3rl9nyx61xkqk7hmqbncy0rrqjz3dmjqsz92y8zaya";
+    };
+  };
+
   sts = {
     src = fetchFromGitHub {
       owner = "vozlt";
