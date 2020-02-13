From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Re-enable pantheon test
Date: Thu, 13 Feb 2020 17:55:43 +0000
Message-ID: <80036.patch.2ea4427e3299@nixpkgs.nixlore.dev>
In-Reply-To: <80036@nixpkgs.nixlore.dev>
References: <80036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80036/commits/2ea4427e3299733572cfce68867ae6f249a3892e
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 1 +
 nixos/tests/all-tests.nix  | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 87e442043904..9b3185d2f6e9 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -71,6 +71,7 @@ in rec {
         (all nixos.tests.fontconfig-default-fonts)
         (all nixos.tests.gnome3-xorg)
         (all nixos.tests.gnome3)
+        (all nixos.tests.pantheon)
         nixos.tests.installer.zfsroot.x86_64-linux or [] # ZFS is 64bit only
         (except ["aarch64-linux"] nixos.tests.installer.lvm)
         (except ["aarch64-linux"] nixos.tests.installer.luksroot)
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0b05279fafde..4e8c6091549d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -224,7 +224,7 @@ in
   #packagekit = handleTest ./packagekit.nix {};
   #pam-oath-login = handleTest ./pam-oath-login.nix {};
   #pam-u2f = handleTest ./pam-u2f.nix {};
-  #pantheon = handleTest ./pantheon.nix {};
+  pantheon = handleTest ./pantheon.nix {};
   #paperless = handleTest ./paperless.nix {};
   #peerflix = handleTest ./peerflix.nix {};
   #pgjwt = handleTest ./pgjwt.nix {};
