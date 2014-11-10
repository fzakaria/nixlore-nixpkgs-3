From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ca: add symlink for sublimetext
Date: Mon, 10 Nov 2014 23:37:19 +0000
Message-ID: <4928.patch.02ce462770ed@nixpkgs.nixlore.dev>
In-Reply-To: <4928@nixpkgs.nixlore.dev>
References: <4928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4928/commits/02ce462770ed5273f26e898b66d5189e78cc6cb7
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/ca.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index 8e653cd42847..453fe36d669d 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -10,6 +10,9 @@ with lib;
       [ { source = "${pkgs.cacert}/etc/ca-bundle.crt";
           target = "ssl/certs/ca-bundle.crt";
         }
+        { source = "${pkgs.cacert}/etc/ca-bundle.crt";
+          target = "ssl/certs/ca-certificates.crt";
+        }
       ];
 
     environment.sessionVariables =
