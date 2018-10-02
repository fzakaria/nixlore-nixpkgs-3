From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] tests: Don't use pkgs.extend. OfBorg will reject it.
Date: Tue, 02 Oct 2018 20:44:59 +0000
Message-ID: <47684.patch.5d594d764ebc@nixpkgs.nixlore.dev>
In-Reply-To: <47684@nixpkgs.nixlore.dev>
References: <47684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47684/commits/5d594d764ebc488075596fbfccdc9baf95925bb1
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The good news is that it worked as expected.
---
 pkgs/test/nixos-functions/default.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/pkgs/test/nixos-functions/default.nix b/pkgs/test/nixos-functions/default.nix
index 3f345152539c..a53157066bb7 100644
--- a/pkgs/test/nixos-functions/default.nix
+++ b/pkgs/test/nixos-functions/default.nix
@@ -8,20 +8,10 @@ lib.optionalAttrs stdenv.hostPlatform.isLinux (
       fileSystems."/".device = "/dev/null";
     }).toplevel;
 
-    nixosTest-test = let
-      # extend pkgs with an extra overlay to make sure pkgs is passed along properly to machines.
-      altPkgs = pkgs.extend (self: super: {
-        # To test pkgs in machine
-        hello_s9e8ghsi = self.hello;
-        # To test lib in test
-        lib = super.lib // { testSubject_dohra8w = "nixosTest"; };
-        # To test pkgs in test
-        dash-test_ny3dseg = "-test";
-       });
-    in altPkgs.nixosTest ({ lib, pkgs, ... }: {
-      name = "${lib.testSubject_dohra8w}${pkgs.dash-test_ny3dseg}"; # These would fail if it's the wrong pkgs or lib
+    nixosTest-test = pkgs.nixosTest ({ lib, pkgs, ... }: {
+      name = "nixosTest-test";
       machine = { pkgs, ... }: {
-        environment.systemPackages = [ pkgs.hello_s9e8ghsi ];
+        environment.systemPackages = [ pkgs.hello ];
       };
       testScript = ''
         $machine->succeed("hello");
