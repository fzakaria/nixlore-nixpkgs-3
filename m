From: "Adrian Parvin D. Ouano" <adrianparvino@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pinentry: remove GTK3 dependency
Date: Mon, 08 Apr 2019 20:49:42 +0000
Message-ID: <59190.patch.ebeb1dc49dbf@nixpkgs.nixlore.dev>
In-Reply-To: <59190@nixpkgs.nixlore.dev>
References: <59190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59190/commits/ebeb1dc49dbf1e34bed9a67ed4ba4e0e297a8653
X-GitHub-Login: adrianparvino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c28fbb048b3c..94359cb415fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4963,6 +4963,7 @@ in
 
   pinentry = callPackage ../tools/security/pinentry {
     libcap = if stdenv.isDarwin then null else libcap;
+    gcr = null;
   };
 
   pinentry_ncurses = res.pinentry.override {
