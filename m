From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perf: fix cross evaluation
Date: Thu, 18 Jan 2018 16:49:24 +0000
Message-ID: <34017.patch.4ca9b43f124e@nixpkgs.nixlore.dev>
In-Reply-To: <34017@nixpkgs.nixlore.dev>
References: <34017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34017/commits/4ca9b43f124efcce2c76d9a5a8cffeec0d821d87
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/perf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
index 0194099742f8..e3dbba0e76e5 100644
--- a/pkgs/os-specific/linux/kernel/perf.nix
+++ b/pkgs/os-specific/linux/kernel/perf.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
 
   makeFlags = if stdenv.hostPlatform == stdenv.buildPlatform
     then null
-    else "CROSS_COMPILE=${stdenv.cc.prefix}";
+    else "CROSS_COMPILE=${stdenv.cc.targetPrefix}";
 
   installFlags = "install install-man ASCIIDOC8=1";
 
