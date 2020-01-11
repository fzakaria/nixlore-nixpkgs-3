From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.xandikos: create module from application
Date: Sat, 11 Jan 2020 06:10:21 +0000
Message-ID: <77493.patch.0b26523b0735@nixpkgs.nixlore.dev>
In-Reply-To: <77493@nixpkgs.nixlore.dev>
References: <77493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77493/commits/0b26523b07353482c1f229aed081617d8a5787de
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f8942bd7a86f..befb21e51a68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6837,6 +6837,9 @@ in {
 
   pony = callPackage ../development/python-modules/pony { };
 
+  xandikos = disabledIf (!isPy3k) (toPythonModule (pkgs.xandikos.override {
+    python3Packages = self;
+  }));
 });
 
 in fix' (extends overrides packages)
