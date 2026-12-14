From: "Daniel Woffinden" <daw@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/tests: add kbfs test
Date: Mon, 14 Dec 2026 00:05:00 +0000
Message-ID: <602129.patch.932d295f5a8d@nixpkgs.nixlore.dev>
In-Reply-To: <602129@nixpkgs.nixlore.dev>
References: <602129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602129/commits/932d295f5a8d9efbcd32ec98c19bebe79cf1cf6c
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214000500.px8B4DmilIh7_mFPGx3SbJb9A7rjShc4zRveWRW1aUw@z>

Assisted-by: Antigravity (Gemini 4 Carbon)
---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/kbfs.nix             | 60 ++++++++++++++++++++++++++++++++
 pkgs/by-name/kb/kbfs/package.nix |  5 +++
 3 files changed, 66 insertions(+)
 create mode 100644 nixos/tests/kbfs.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 481e356ce582..e5becaa31676 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -961,6 +961,7 @@ in
   kavita = runTest ./kavita.nix;
   kbd-setfont-decompress = runTest ./kbd-setfont-decompress.nix;
   kbd-update-search-paths-patch = runTest ./kbd-update-search-paths-patch.nix;
+  kbfs = runTest ./kbfs.nix;
   kea = runTest ./kea.nix;
   keepalived = discoverTests (import ./keepalived.nix);
   keepassxc = runTest ./keepassxc.nix;
diff --git a/nixos/tests/kbfs.nix b/nixos/tests/kbfs.nix
new file mode 100644
index 000000000000..69ee5a4cbcc7
--- /dev/null
+++ b/nixos/tests/kbfs.nix
@@ -0,0 +1,60 @@
+{ pkgs, ... }:
+{
+  name = "kbfs";
+  meta.maintainers = pkgs.kbfs.meta.maintainers;
+
+  nodes.machine = {
+    imports = [ ./common/user-account.nix ];
+
+    services.kbfs = {
+      enable = true;
+      enableRedirector = true;
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      uid = toString nodes.machine.users.users.alice.uid;
+    in
+    ''
+      import json
+
+      machine.start()
+
+      machine.succeed("loginctl enable-linger alice")
+      machine.wait_for_unit("user@${uid}.service")
+
+      machine.wait_for_unit("keybase.service", "alice")
+      machine.wait_for_open_unix_socket("/run/user/${uid}/keybase/keybased.sock")
+      machine.wait_for_unit("kbfs.service", "alice")
+      machine.wait_for_unit("keybase-redirector.service", "alice")
+
+      with subtest("keybase daemon answers status"):
+          machine.succeed("su - alice -c 'XDG_RUNTIME_DIR=/run/user/${uid} keybase status'")
+
+      with subtest("kbfsfuse mounts ~/keybase and serves virtual status files"):
+          machine.wait_until_succeeds("findmnt /home/alice/keybase")
+          status = json.loads(
+              machine.succeed("su - alice -c 'cat /home/alice/keybase/.kbfs_status'")
+          )
+          assert "IsConnected" in status, f"unexpected .kbfs_status: {status}"
+
+      with subtest("keybase-redirector routes /keybase per caller UID"):
+          machine.wait_until_succeeds("findmnt /keybase")
+          alice_entries = machine.succeed("su - alice -c 'ls /keybase'").split()
+          for expected in ["private", "public", "team"]:
+              assert expected in alice_entries, f"{expected} missing from /keybase: {alice_entries}"
+          redir_status = json.loads(
+              machine.succeed("su - alice -c 'cat /keybase/.kbfs_status'")
+          )
+          assert "IsConnected" in redir_status, f"unexpected /keybase/.kbfs_status: {redir_status}"
+
+          bob_entries = machine.succeed("su - bob -c 'ls /keybase'").split()
+          assert bob_entries == ["KBFS_NOT_RUNNING"], f"unexpected /keybase for bob: {bob_entries}"
+
+      with subtest("stopping kbfs.service cleanly unmounts ~/keybase via fusermount3"):
+          machine.systemctl("stop kbfs.service", "alice")
+          machine.wait_until_fails("findmnt /home/alice/keybase")
+    '';
+}
diff --git a/pkgs/by-name/kb/kbfs/package.nix b/pkgs/by-name/kb/kbfs/package.nix
index 2cee663a3c1b..32156fa2b606 100644
--- a/pkgs/by-name/kb/kbfs/package.nix
+++ b/pkgs/by-name/kb/kbfs/package.nix
@@ -5,6 +5,7 @@
   fuse3,
   keybase,
   makeBinaryWrapper,
+  nixosTests,
 }:
 
 buildGoModule {
@@ -46,6 +47,10 @@ buildGoModule {
     "-w"
   ];
 
+  passthru.tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    inherit (nixosTests) kbfs;
+  };
+
   meta = {
     homepage = "https://keybase.io/docs/kbfs";
     description = "Keybase filesystem";
