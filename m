From: "Nick Spinale" <nick@nickspinale.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aggregateModules: fix cross-compilation
Date: Thu, 12 Sep 2019 16:21:00 +0000
Message-ID: <68596.patch.9505390a5b66@nixpkgs.nixlore.dev>
In-Reply-To: <68596@nixpkgs.nixlore.dev>
References: <68596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68596/commits/9505390a5b66d03c5d061169c55f96b58fc29b12
X-GitHub-Login: nspin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kmod/aggregator.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kmod/aggregator.nix b/pkgs/os-specific/linux/kmod/aggregator.nix
index cd138f1d7f55..482c464826e8 100644
--- a/pkgs/os-specific/linux/kmod/aggregator.nix
+++ b/pkgs/os-specific/linux/kmod/aggregator.nix
@@ -5,6 +5,8 @@ buildEnv {
 
   paths = modules;
 
+  nativeBuildInputs = [ kmod ];
+
   postBuild =
     ''
       source ${stdenvNoCC}/setup
@@ -29,7 +31,7 @@ buildEnv {
       # kernel version number, otherwise depmod will use `uname -r'.
       if test -w $out/lib/modules/$kernelVersion; then
           rm -f $out/lib/modules/$kernelVersion/modules.!(builtin*|order*)
-          ${kmod}/bin/depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
+          depmod -b $out -C $out/etc/depmod.d -a $kernelVersion
       fi
     '';
 }
