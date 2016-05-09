From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] use more readable way to switch gentoo compatibility
Date: Mon, 09 May 2016 09:04:03 +0000
Message-ID: <15315.patch.33921b457de3@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/33921b457de38da4f7069f785e10bd7de1778585
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/roles/nginx.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/flyingcircus/roles/nginx.nix b/nixos/modules/flyingcircus/roles/nginx.nix
index 15fc717d65a4..547ee4519621 100644
--- a/nixos/modules/flyingcircus/roles/nginx.nix
+++ b/nixos/modules/flyingcircus/roles/nginx.nix
@@ -238,12 +238,14 @@ in
             }
         }
         '';
-      } //
-      (if cfg.compat.gentoo.enable
-       then {
-        "nginx/local".source = /etc/local/nginx;
-        "nginx/fastcgi_params".source = /etc/local/nginx/fastcgi_params;
-      }
-      else {});
+      "nginx/local" = {
+        source = /etc/local/nginx;
+        enable = cfg.compat.gentoo.enable;
+      };
+      "nginx/fastcgi_params" = {
+        source = /etc/local/nginx/fastcgi_params;
+        enable = cfg.compat.gentoo.enable;
+      };
     };
-  }
+  };
+}
