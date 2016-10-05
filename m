From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] phabricator module: add baseURI, add openssh to path
Date: Wed, 05 Oct 2016 15:04:58 +0000
Message-ID: <19263.patch.b0927e652999@nixpkgs.nixlore.dev>
In-Reply-To: <19263@nixpkgs.nixlore.dev>
References: <19263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19263/commits/b0927e6529995ea9b4987de31f2b632e5b5d60e8
X-GitHub-Login: oida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/phabricator.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/misc/phabricator.nix b/nixos/modules/services/misc/phabricator.nix
index 214850006816..38a96042139e 100644
--- a/nixos/modules/services/misc/phabricator.nix
+++ b/nixos/modules/services/misc/phabricator.nix
@@ -20,6 +20,12 @@ in {
         default = true;
         description = "Enables TLS on the nginx vhost and redirects to it.";
       };
+
+      baseURI = mkOption {
+        type = types.str;
+        example = "https://phabricator.example.com";
+        description = "Base URI for phabricator.";
+      };
     };
   };
 
