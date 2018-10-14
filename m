From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: fixup fu-config's attempt to find daemon.conf
Date: Sun, 14 Oct 2018 18:00:06 +0000
Message-ID: <48430.patch.dd8fcc3ad2a6@nixpkgs.nixlore.dev>
In-Reply-To: <48430@nixpkgs.nixlore.dev>
References: <48430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48430/commits/dd8fcc3ad2a6edbd380f7eaa19b4a0ebca46c5b5
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d720e9cd7cc9bbdece9442c6676e83e05d4c89b9)
---
 pkgs/os-specific/linux/firmware/fwupd/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
index e29dd2e6ee53..8d69291edbdd 100644
--- a/pkgs/os-specific/linux/firmware/fwupd/default.nix
+++ b/pkgs/os-specific/linux/firmware/fwupd/default.nix
@@ -46,6 +46,11 @@ in stdenv.mkDerivation {
 
     patchShebangs .
     substituteInPlace data/installed-tests/fwupdmgr.test.in --subst-var-by installedtestsdir "$installedTests/share/installed-tests/fwupd"
+
+    # /etc/daemon.conf
+    substituteInPlace meson.build --replace \
+      "conf.set_quoted('SYSCONFDIR', sysconfdir)" \
+      "conf.set_quoted('SYSCONFDIR', '/etc')"
   '';
 
   # /etc/os-release not available in sandbox
