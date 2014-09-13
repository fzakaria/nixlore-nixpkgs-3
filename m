From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added version to bashmount's derivation name.
Date: Sat, 13 Sep 2014 21:33:22 +0000
Message-ID: <4070.patch.d5b5c011805f@nixpkgs.nixlore.dev>
In-Reply-To: <4070@nixpkgs.nixlore.dev>
References: <4070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4070/commits/d5b5c011805f2261f769366bc8bb3c8e9d53b29d
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/bashmount/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/filesystems/bashmount/default.nix b/pkgs/tools/filesystems/bashmount/default.nix
index c023e2e6cceb..ce2bb9349698 100644
--- a/pkgs/tools/filesystems/bashmount/default.nix
+++ b/pkgs/tools/filesystems/bashmount/default.nix
@@ -1,7 +1,7 @@
 {stdenv, fetchurl}:
 
 stdenv.mkDerivation rec {
-  name = "bashmount";
+  name = "bashmount-${version}";
   version = "3.2.0";
 
   src = fetchurl {
