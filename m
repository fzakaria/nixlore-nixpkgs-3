From: "Levi Campbell" <levicc00123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] Added memcache, a memcache client library for haskell. (from hackage)
Date: Sat, 08 Nov 2014 20:55:39 +0000
Message-ID: <4899.patch.534a497077ed@nixpkgs.nixlore.dev>
In-Reply-To: <4899@nixpkgs.nixlore.dev>
References: <4899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4899/commits/534a497077edfe8df9321229b73cd0588b72c855
X-GitHub-Login: levicc00123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/haskell/memcache/0.0.0.nix           | 14 ++++++++++++++
 1 file changed, 14 insertions(+)
 create mode 100644 pkgs/development/libraries/haskell/memcache/0.0.0.nix

diff --git a/pkgs/development/libraries/haskell/memcache/0.0.0.nix b/pkgs/development/libraries/haskell/memcache/0.0.0.nix
new file mode 100644
index 000000000000..88fe5de047b1
--- /dev/null
+++ b/pkgs/development/libraries/haskell/memcache/0.0.0.nix
@@ -0,0 +1,14 @@
+{ haskellPackages ? (import <nixpkgs> {}).haskellPackages }:
+
+with haskellPackages; cabal.mkDerivation (self: {
+  pname = "memcache";
+  version = "0.0.0";
+  sha256 = "0bwnr28wn5anc2bcg2fwci3rgn2ykxp1gg58qg97d7lw1djmikwr";
+  buildDepends = [ binary blazeBuilder network ];
+  meta = {
+    homepage = "https://github.com/dterei/memcache-hs";
+    description = "A memcached client library";
+    license = self.stdenv.lib.licenses.bsd3;
+    platforms = self.ghc.meta.platforms;
+  };
+})
