From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perf: Point tipdir to path in $out
Date: Sat, 09 Jul 2016 17:24:00 +0000
Message-ID: <16818.patch.848bca5d513b@nixpkgs.nixlore.dev>
In-Reply-To: <16818@nixpkgs.nixlore.dev>
References: <16818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16818/commits/848bca5d513b7331c62e595e267db932cb014052
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default it looks in /share, and then in the build directory.
Updating this corrects an error which shows up on `perf report`:

    Cannot load tips.txt file, please install perf!
---
 pkgs/os-specific/linux/kernel/perf.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/perf.nix b/pkgs/os-specific/linux/kernel/perf.nix
index ad80d2ed93c2..3f3ce3eb2b8c 100644
--- a/pkgs/os-specific/linux/kernel/perf.nix
+++ b/pkgs/os-specific/linux/kernel/perf.nix
@@ -39,7 +39,11 @@ stdenv.mkDerivation {
     /* I don't want cross-python or cross-perl -
        I don't know if cross-python even works */
     propagatedBuildInputs = [ elfutils.crossDrv newt.crossDrv ];
-    makeFlags = "CROSS_COMPILE=${stdenv.cross.config}-";
+    makeFlags = [
+      "CROSS_COMPILE=${stdenv.cross.config}-"
+      "tipdir=$out/share/doc/perf-tip"
+    ];
+
     elfutils = elfutils.crossDrv;
     inherit (kernel.crossDrv) src patches;
   };
