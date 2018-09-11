From: "Herman Fries" <h.fries@nyris.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchNuGet: Add support for sha512
Date: Tue, 11 Sep 2018 09:49:19 +0000
Message-ID: <46516.patch.e8cbc8e62295@nixpkgs.nixlore.dev>
In-Reply-To: <46516@nixpkgs.nixlore.dev>
References: <46516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46516/commits/e8cbc8e6229523ce4c36ccc332f3b91e60db1783
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchnuget/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchnuget/default.nix b/pkgs/build-support/fetchnuget/default.nix
index 960bc3c1ffb2..87018e59c79b 100644
--- a/pkgs/build-support/fetchnuget/default.nix
+++ b/pkgs/build-support/fetchnuget/default.nix
@@ -5,6 +5,7 @@ attrs @
 , version
 , url ? "https://www.nuget.org/api/v2/package/${baseName}/${version}"
 , sha256 ? ""
+, sha512 ? ""
 , md5 ? ""
 , ...
 }:
@@ -13,7 +14,7 @@ if md5 != "" then
 else
   buildDotnetPackage ({
     src = fetchurl {
-      inherit url sha256;
+      inherit url sha256 sha512;
       name = "${baseName}.${version}.zip";
     };
 
