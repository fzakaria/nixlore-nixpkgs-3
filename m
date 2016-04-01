From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nix: allow undefined symbols for Perl plugins
Date: Fri, 01 Apr 2016 22:06:08 +0000
Message-ID: <14379.patch.9058ca6a9425@nixpkgs.nixlore.dev>
In-Reply-To: <14379@nixpkgs.nixlore.dev>
References: <14379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14379/commits/9058ca6a9425d25bd6ace92815f2b8e37b92be44
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 608fb31df783..cc140227343c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -68,6 +68,9 @@ let
 
     enableParallelBuilding = true;
 
+    # Builds Perl plugins.
+    NIX_ENFORCE_NO_SHLIB_UNDEFINED = false;
+
     meta = {
       description = "Powerful package manager that makes package management reliable and reproducible";
       longDescription = ''
