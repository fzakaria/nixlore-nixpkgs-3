From: "Vladimir Still" <vl.still@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] perf: Allow proceeding in build even if patch fails. Patching fails for linux 3.13 but it builds OK.
Date: Fri, 07 Feb 2014 17:50:40 +0000
Message-ID: <1702.patch.70e4f8f928f8@nixpkgs.nixlore.dev>
In-Reply-To: <1702@nixpkgs.nixlore.dev>
References: <1702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1702/commits/70e4f8f928f8cc29414b3d49d92cb328f85a4437
X-GitHub-Login: vlstill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/perf.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
index 0a92e39c153a..f486f55654e6 100644
--- a/pkgs/os-specific/linux/kernel/perf.nix
+++ b/pkgs/os-specific/linux/kernel/perf.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation {
   preConfigure = ''
     cd tools/perf
     sed -i s,/usr/include/elfutils,$elfutils/include/elfutils, Makefile
-    patch -p1 < ${./perf.diff}
+    patch -p1 < ${./perf.diff} || true
     [ -f bash_completion ] && sed -i 's,^have perf,_have perf,' bash_completion
     export makeFlags="DESTDIR=$out $makeFlags"
   '';
