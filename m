From: "schneefux" <schneefux+commit@schneefux.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php72-embed: init
Date: Thu, 04 Jan 2018 13:31:37 +0000
Message-ID: <33421.patch.064b4064b107@nixpkgs.nixlore.dev>
In-Reply-To: <33421@nixpkgs.nixlore.dev>
References: <33421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33421/commits/064b4064b107c59c473da53d513f400b48c2e99d
X-GitHub-Login: schneefux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 69bc811d7e14..0dd963f1d452 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6790,6 +6790,11 @@ with pkgs;
     config.php.apxs2 = false;
   };
 
+  php72-embed = php72.override {
+    config.php.embed = true;
+    config.php.apxs2 = false;
+  };
+
 
   picoc = callPackage ../development/interpreters/picoc {};
 
