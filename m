From: "Alexander Kahl" <ak@sodosopa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Work around circular dep on Darwin
Date: Tue, 14 Feb 2017 12:27:25 +0000
Message-ID: <22789.patch.cc7435d87a52@nixpkgs.nixlore.dev>
In-Reply-To: <22789@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789/commits/cc7435d87a52e3517e7be14832a3dd9cffe6e9ca
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c629fef5498..0385fa84a0ff 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10878,7 +10878,7 @@ in
 
   krb5 = callPackage ../development/libraries/kerberos/krb5.nix {
     inherit (buildPackages.darwin) bootstrap_cmds;
-    enableSystemVerto = true;
+    enableSystemVerto = !stdenv.isDarwin; # Circular dependency
   };
   krb5Full = krb5;
   libkrb5 = krb5.override { type = "lib"; };
