From: "Michael Raskin" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] Fix fetchzip for actuall zip files
Date: Sat, 10 Jan 2015 15:14:11 +0000
Message-ID: <5690.patch.5a104cdcd913@nixpkgs.nixlore.dev>
In-Reply-To: <5690@nixpkgs.nixlore.dev>
References: <5690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5690/commits/5a104cdcd91363c0baeb66274cb5ada903e802c0
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ed097ab50201f75a6b81a3d0b5c74ad4b163f53)
Signed-off-by: Domen Kožar <domen@dev.si>
---
 pkgs/build-support/fetchzip/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 12fb69ba8efd..dd927ed83633 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -12,7 +12,7 @@
 , url
 , ... } @ args:
 
-fetchurl ({
+lib.overrideDerivation (fetchurl ({
   name = args.name or (baseNameOf url);
 
   recursiveHash = true;
@@ -39,4 +39,6 @@ fetchurl ({
       mv $out/$fn/* "$out/"
       rmdir "$out/$fn"
     '';
-} // args)
+} // args))
+# Hackety-hack: we actually need unzip hooks, too
+(x: {nativeBuildInputs = x.nativeBuildInputs++ [unzip];})
