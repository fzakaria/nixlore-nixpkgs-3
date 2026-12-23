From: "Paul Joubert" <paul@trespaul.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] doc: use fenced code blocks
Date: Wed, 23 Dec 2026 14:18:33 +0000
Message-ID: <606430.patch.3d06de1acd73@nixpkgs.nixlore.dev>
In-Reply-To: <606430@nixpkgs.nixlore.dev>
References: <606430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606430/commits/3d06de1acd7320fe07269458083264ffd15e4204
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223141833.YPw9quH6ehVuWp8d7kp6e7P4Y6TWWj0AheGdhg9UNbQ@z>

---
 doc/packages/fuse.section.md                  | 16 +++---
 maintainers/README.md                         | 28 ++++++-----
 .../manual/installation/installing.chapter.md |  2 +-
 nixos/modules/services/backup/borgbackup.md   | 49 ++++++++++++-------
 nixos/modules/services/hardware/trezord.md    |  6 ++-
 pkgs/build-support/testers/test/README.md     |  6 ++-
 6 files changed, 66 insertions(+), 41 deletions(-)

diff --git a/doc/packages/fuse.section.md b/doc/packages/fuse.section.md
index fbb8fc24ab28..e2f78500c0ae 100644
--- a/doc/packages/fuse.section.md
+++ b/doc/packages/fuse.section.md
@@ -9,15 +9,19 @@ macFUSE currently isn't packaged in Nixpkgs, mainly because it includes a kernel
 
 If a package fails to run on macOS with an error message similar to the following, it's a likely sign that you need to have macFUSE installed.
 
-    dyld: Library not loaded: /usr/local/lib/libfuse.2.dylib
-    Referenced from: /nix/store/w8bi72bssv0bnxhwfw3xr1mvn7myf37x-sshfs-fuse-2.10/bin/sshfs
-    Reason: image not found
-    [1]    92299 abort      /nix/store/w8bi72bssv0bnxhwfw3xr1mvn7myf37x-sshfs-fuse-2.10/bin/sshfs
+```text
+dyld: Library not loaded: /usr/local/lib/libfuse.2.dylib
+Referenced from: /nix/store/w8bi72bssv0bnxhwfw3xr1mvn7myf37x-sshfs-fuse-2.10/bin/sshfs
+Reason: image not found
+[1]    92299 abort      /nix/store/w8bi72bssv0bnxhwfw3xr1mvn7myf37x-sshfs-fuse-2.10/bin/sshfs
+```
 
 Package maintainers may often encounter the following error when building FUSE packages on macOS:
 
-    checking for fuse.h... no
-    configure: error: No fuse.h found.
+```text
+checking for fuse.h... no
+configure: error: No fuse.h found.
+```
 
 This happens on autoconf-based projects that use `AC_CHECK_HEADERS` or `AC_CHECK_LIBS` to detect libfuse, and will occur even when the `fuse` package is included in `buildInputs`.
 It happens because libfuse headers throw an error on macOS if the `FUSE_USE_VERSION` macro is undefined.
diff --git a/maintainers/README.md b/maintainers/README.md
index f91b05c6a49b..d4e799d677c8 100644
--- a/maintainers/README.md
+++ b/maintainers/README.md
@@ -105,22 +105,26 @@ When adding users to [`maintainer-list.nix`](./maintainer-list.nix), the followi
 
   First receive their key from a keyserver:
 
-      $ gpg --recv-keys 0xF04F7A19AAA63AFE
-      gpg: key 0xF04F7A19AAA63AFE: public key "Example <user@example.com>" imported
-      gpg: Total number processed: 1
-      gpg:               imported: 1
+  ```shellsession
+  $ gpg --recv-keys 0xF04F7A19AAA63AFE
+  gpg: key 0xF04F7A19AAA63AFE: public key "Example <user@example.com>" imported
+  gpg: Total number processed: 1
+  gpg:               imported: 1
+  ```
 
   Then check the commit is signed by that key:
 
-      $ git log --show-signature
-      commit b87862a4f7d32319b1de428adb6cdbdd3a960153
-      gpg: Signature made Wed Mar 12 13:32:24 2003 +0000
-      gpg:                using RSA key 000000002A7064230AED3C11F04F7A19AAA63AFE
-      gpg: Good signature from "Example User <user@example.com>
-      Author: Example User <user@example.com>
-      Date:   Wed Mar 12 13:32:24 2003 +0000
+  ```shellsession
+  $ git log --show-signature
+  commit b87862a4f7d32319b1de428adb6cdbdd3a960153
+  gpg: Signature made Wed Mar 12 13:32:24 2003 +0000
+  gpg:                using RSA key 000000002A7064230AED3C11F04F7A19AAA63AFE
+  gpg: Good signature from "Example User <user@example.com>"
+  Author: Example User <user@example.com>
+  Date:   Wed Mar 12 13:32:24 2003 +0000
 
-          maintainers: adding example
+      maintainers: adding example
+  ```
 
   and validate that there is a `Good signature` and the printed key matches the user's submitted key.
 
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index 8ae6c5739cf1..d5c6fd00e8d0 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -497,7 +497,7 @@ reboot
     ./hardware-configuration.nix
   ];
 
-  boot.loader.grub.device = "/dev/sda";   # (for BIOS systems only)
+  boot.loader.grub.device = "/dev/sda"; # (for BIOS systems only)
   boot.loader.systemd-boot.enable = true; # (for UEFI systems only)
 
   # Note: setting fileSystems is generally not
diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 8d230b31d266..b64e7d793cb3 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -123,34 +123,45 @@ To backup your home directory to borgbase you have to:
   - Generate a SSH key without a password, to access the remote server.
     E.g.
 
-        sudo ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_borgbase
+    ```bash
+    sudo ssh-keygen -N '' -t ed25519 -f /run/keys/id_ed25519_borgbase
+    ```
 
   - Create the repository on the server by following the instructions for your hosting server.
   - Initialize the repository on the server.
     Eg.
 
-        sudo borg init --encryption=repokey-blake2  \
-            --rsh "ssh -i /run/keys/id_ed25519_borgbase" \
-            zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo
+    ```bash
+    sudo borg init --encryption=repokey-blake2  \
+        --rsh "ssh -i /run/keys/id_ed25519_borgbase" \
+        zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo
+    ```
 
   - Add it to your NixOS configuration, e.g.
 
-        {
-            services.borgbackup.jobs = {
-            my_Remote_Backup = {
-                paths = [ "/" ];
-                exclude = [ "/nix" "'**/.cache'" ];
-                repo =  "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
-                  encryption = {
-                  mode = "repokey-blake2";
-                  passCommand = "cat /run/keys/borgbackup_passphrase";
-                };
-                environment = { BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase"; };
-                compression = "auto,lzma";
-                startAt = "daily";
-            };
+    ```nix
+    {
+      services.borgbackup.jobs = {
+        my_Remote_Backup = {
+          paths = [ "/" ];
+          exclude = [
+            "/nix"
+            "'**/.cache'"
+          ];
+          repo = "zzz2aaaaa@zzz2aaaaa.repo.borgbase.com:repo";
+          encryption = {
+            mode = "repokey-blake2";
+            passCommand = "cat /run/keys/borgbackup_passphrase";
           };
-        }}
+          environment = {
+            BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase";
+          };
+          compression = "auto,lzma";
+          startAt = "daily";
+        };
+      };
+    }
+    ```
 
 ## Vorta backup client for the desktop {#opt-services-backup-borgbackup-vorta}
 
diff --git a/nixos/modules/services/hardware/trezord.md b/nixos/modules/services/hardware/trezord.md
index 55b2007cf412..4e711158ed4a 100644
--- a/nixos/modules/services/hardware/trezord.md
+++ b/nixos/modules/services/hardware/trezord.md
@@ -10,6 +10,10 @@ For more information, guides and documentation, see <https://wiki.trezor.io>.
 
 To enable Trezor support, add the following to your {file}`configuration.nix`:
 
-    services.trezord.enable = true;
+```nix
+{
+  services.trezord.enable = true;
+}
+```
 
 This will add all necessary udev rules and start Trezor Bridge.
diff --git a/pkgs/build-support/testers/test/README.md b/pkgs/build-support/testers/test/README.md
index 2ae1207984ad..e11646a2646f 100644
--- a/pkgs/build-support/testers/test/README.md
+++ b/pkgs/build-support/testers/test/README.md
@@ -1,7 +1,9 @@
 # Tests *for the testers*
 
-    cd nixpkgs
-    nix-build -A tests.testers
+```bash
+cd nixpkgs
+nix-build -A tests.testers
+```
 
 Tests generally derive their own correctness from simplicity, which in the case of testers (themselves functions) does not always work out.
 Hence the need for tests that test the testers.
