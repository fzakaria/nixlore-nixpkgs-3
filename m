From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] phabricator module: add baseURI, add openssh to path
Date: Fri, 07 Oct 2016 08:54:12 +0000
Message-ID: <19319.patch.b0927e652999@nixpkgs.nixlore.dev>
In-Reply-To: <19319@nixpkgs.nixlore.dev>
References: <19319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19319/commits/b0927e6529995ea9b4987de31f2b632e5b5d60e8
X-GitHub-Login: hschaeidt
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
 
