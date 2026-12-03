From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.thunderbird: init
Date: Thu, 03 Dec 2026 01:12:03 +0000
Message-ID: <596874.patch.46d05a4117cc@nixpkgs.nixlore.dev>
In-Reply-To: <596874@nixpkgs.nixlore.dev>
References: <596874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596874/commits/46d05a4117cc2a1db9b00c45db5b8921e1f000e3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6.2-Astra medium
---
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/thunderbird.nix                   | 20 +++++++++++++++++++
 .../mailreaders/thunderbird/packages.nix      | 13 +++++++++++-
 .../mailreaders/thunderbird/wrapper.nix       |  4 ++++
 4 files changed, 37 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/thunderbird.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5a752dc1ff57..c87478df4139 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1920,6 +1920,7 @@ in
   test-containers-bittorrent = runTest ./test-containers-bittorrent.nix;
   thanos = runTest ./thanos.nix;
   thelounge = runTest ./thelounge.nix;
+  thunderbird = runTest ./thunderbird.nix;
   tiddlywiki = runTest ./tiddlywiki.nix;
   tigervnc = handleTest ./tigervnc.nix { };
   tika = runTest ./tika.nix;
diff --git a/nixos/tests/thunderbird.nix b/nixos/tests/thunderbird.nix
new file mode 100644
index 000000000000..50b7ba23243e
--- /dev/null
+++ b/nixos/tests/thunderbird.nix
@@ -0,0 +1,20 @@
+{ pkgs, ... }:
+{
+  name = "thunderbird";
+  meta.maintainers = pkgs.thunderbird.meta.maintainers;
+
+  containers.machine = {
+    imports = [ ./common/x11.nix ];
+    programs.thunderbird.enable = true;
+  };
+
+  enableOCR = true;
+
+  testScript = ''
+    machine.wait_for_x()
+    machine.succeed("thunderbird >&2 &")
+    machine.wait_for_window("Thunderbird")
+    machine.wait_for_text("Add your email address")
+    machine.screenshot("startup")
+  '';
+}
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
index b89b6d75a599..fa02bb938082 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/packages.nix
@@ -5,6 +5,7 @@
   callPackage,
   fetchurl,
   fetchpatch2,
+  nixosTests,
   config,
 }:
 
@@ -14,12 +15,18 @@ let
       version,
       sha512,
       updateScript,
+      tests ? { },
       applicationName ? "Thunderbird",
       broken ? stdenv.buildPlatform.is32bit,
     }:
     (buildMozillaMach rec {
       pname = "thunderbird";
-      inherit version updateScript applicationName;
+      inherit
+        version
+        updateScript
+        applicationName
+        tests
+        ;
       application = "comm/mail";
       binaryName = "thunderbird";
       src = fetchurl {
@@ -86,6 +93,10 @@ rec {
   thunderbird = thunderbird-latest;
 
   thunderbird-latest = common {
+    tests = {
+      inherit (nixosTests) thunderbird;
+    };
+
     version = "162.0";
     sha512 = "f67bf77d376073a8026a5af581d2bc4cba077c5bab2b560d2c02b2cc7709ec550ad5ef5f3f8efd08ff22094a69b2c1cb79437d442ff71aaea654b2f098021205";
 
diff --git a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
index 79fa939872f8..0f1598759071 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird/wrapper.nix
@@ -35,4 +35,8 @@ browser: args:
         } ':' "${lib.makeLibraryPath [ gpgme ]}" \
         --prefix PATH ':' "${lib.makeBinPath [ gnupg ]}"
     '';
+
+    passthru = old.passthru // {
+      tests = browser.tests or { };
+    };
   })
