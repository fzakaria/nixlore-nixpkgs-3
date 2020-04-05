From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/50] gnuradio: add comments to wrapper
Date: Sun, 05 Apr 2020 21:49:04 +0000
Message-ID: <84401.patch.8f11f488ac4c@nixpkgs.nixlore.dev>
In-Reply-To: <84401@nixpkgs.nixlore.dev>
References: <84401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84401/commits/8f11f488ac4c7472701dacfe4398ef3f281cc0ed
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/gnuradio/wrapper.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/radio/gnuradio/wrapper.nix b/pkgs/applications/radio/gnuradio/wrapper.nix
index a1621f13cfbc..b6fddc55e0f0 100644
--- a/pkgs/applications/radio/gnuradio/wrapper.nix
+++ b/pkgs/applications/radio/gnuradio/wrapper.nix
@@ -26,12 +26,17 @@ symlinkJoin rec {
   };
 
   postBuild = ''
+    # Here just to make sure they are different
     echo unwrapped python ${unwrapped.pythonEnv}
     echo our python is ${pythonEnv}
     for bin in $out/bin/*; do
+      # we patch only text files in $out/bin
       if [[ "$(file -L --mime-type --brief "$bin")" =~ "text/" ]]; then
+        # we can't patch them if they are read only links
         cp -L "$bin" $bin.tmp
+        # replace the python intereter that was used originally in the unwrapped version
         sed -i s,${unwrapped.pythonEnv},${pythonEnv},g "$bin".tmp
+        # This will used what's in pythonEnv, not unwrapped.pythonEnv
         patchShebangs $bin.tmp
         mv -f $bin.tmp $bin
       fi
