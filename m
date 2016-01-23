From: "Benjamin Staffin" <bstaffin@fitbit.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: add statsd to the available modules
Date: Sat, 23 Jan 2016 22:29:04 +0000
Message-ID: <12580.patch.9bad9c8bf3b2@nixpkgs.nixlore.dev>
In-Reply-To: <12580@nixpkgs.nixlore.dev>
References: <12580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12580/commits/9bad9c8bf3b22910d7ec0cad0e386ae2ff2adc9a
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
index d0d587eb0410..efa84f0fa670 100644
--- a/pkgs/servers/http/nginx/modules.nix
+++ b/pkgs/servers/http/nginx/modules.nix
@@ -108,4 +108,13 @@
     };
     inputs = [ pkgs.pam ];
   };
+
+  statsd = {
+    src = fetchFromGitHub {
+      owner = "zebrafishlabs";
+      repo = "nginx-statsd";
+      rev = "b756a12abf110b9e36399ab7ede346d4bb86d691";
+      sha256 = "1psrb5v071idlplvbnaq904nlhqw1zrbw4aawfs278zcdmq67zn8";
+    };
+  };
 }
