From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uwsgi: enable cgi plugin
Date: Sat, 01 Oct 2016 16:11:10 +0000
Message-ID: <19137.patch.ad9db0a1e87b@nixpkgs.nixlore.dev>
In-Reply-To: <19137@nixpkgs.nixlore.dev>
References: <19137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19137/commits/ad9db0a1e87b0f89f228b0bcb8747df450e831bc
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/uwsgi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/servers/uwsgi/default.nix b/pkgs/servers/uwsgi/default.nix
index dd6eeff616f0..ac2130d2917c 100644
--- a/pkgs/servers/uwsgi/default.nix
+++ b/pkgs/servers/uwsgi/default.nix
@@ -25,6 +25,10 @@ let pythonPlugin = pkg : lib.nameValuePair "python${if pkg ? isPy2 then "2" else
                     path = "plugins/rack";
                     inputs = [ ruby ];
                   })
+                  (lib.nameValuePair "cgi" {
+                    path = "plugins/cgi";
+                    inputs = [ ];
+                  })
                 ];
 
     getPlugin = name:
