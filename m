From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] elfutils: don't disable format hardening
Date: Fri, 16 Nov 2018 14:18:08 +0000
Message-ID: <50456.patch.79d730a91699@nixpkgs.nixlore.dev>
In-Reply-To: <50456@nixpkgs.nixlore.dev>
References: <50456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50456/commits/79d730a91699c03ff266458d56de00d7f6fca22b
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/elfutils/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/misc/elfutils/default.nix b/pkgs/development/tools/misc/elfutils/default.nix
index f13f008e485f..1657b85aeaa8 100644
--- a/pkgs/development/tools/misc/elfutils/default.nix
+++ b/pkgs/development/tools/misc/elfutils/default.nix
@@ -16,7 +16,6 @@ stdenv.mkDerivation rec {
     patchShebangs tests
   '';
 
-  hardeningDisable = [ "format" ];
 
   # We need bzip2 in NativeInputs because otherwise we can't unpack the src,
   # as the host-bzip2 will be in the path.
