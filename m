From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/keymap: Workaround xterm not in focus
Date: Wed, 10 Jan 2018 20:21:47 +0000
Message-ID: <33719.patch.552b9ec65e8c@nixpkgs.nixlore.dev>
In-Reply-To: <33719@nixpkgs.nixlore.dev>
References: <33719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33719/commits/552b9ec65e8cbe0b6bd9a20cb0aecff6c5a1d10b
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keymap.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/keymap.nix b/nixos/tests/keymap.nix
index c431c1a34174..7b7e74a9f402 100644
--- a/nixos/tests/keymap.nix
+++ b/nixos/tests/keymap.nix
@@ -101,6 +101,11 @@ let
           $machine->succeed("$cmd ${testReader} $shellTestdata &");
           while (my ($testname, $qwerty, $expect) = splice(@testdata, 0, 3)) {
             waitCatAndDelete "/tmp/reader.ready";
+
+            # Workaround for xterm not being in focus.
+            if ($desc eq "Xorg keymap") {
+              $machine->succeed("${pkgs.xdotool}/bin/xdotool search --class testterm windowactivate --sync");
+            }
             $machine->sendKeys($qwerty);
           };
           my $exitcode = waitCatAndDelete "/tmp/reader.exit";
@@ -111,7 +116,7 @@ let
       $machine->waitForX;
 
       mkTest "VT keymap", "openvt -sw --";
-      mkTest "Xorg keymap", "DISPLAY=:0 xterm -fullscreen -e";
+      mkTest "Xorg keymap", "DISPLAY=:0 xterm -class testterm -fullscreen -e";
     '';
   };
 
