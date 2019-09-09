From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xterm: Disable by default
Date: Mon, 09 Sep 2019 18:29:45 +0000
Message-ID: <68371.patch.e2f95043e625@nixpkgs.nixlore.dev>
In-Reply-To: <68371@nixpkgs.nixlore.dev>
References: <68371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68371/commits/e2f95043e625362ca2a8ca29e5c93e4fa7c41c22
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And add notice explaining how it's replaced by `xsession`.
---
 nixos/doc/manual/release-notes/rl-1909.xml            | 6 +++---
 nixos/modules/services/x11/desktop-managers/xterm.nix | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index f9cea242c153..d4f349466148 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -449,9 +449,9 @@
    </listitem>
    <listitem>
      <para>
-       <option>services.xserver.desktopManager.xterm</option> is now disabled by default if <literal>stateVersion</literal> is 19.09 or higher.
-       Previously the xterm desktopManager was enabled when xserver was enabled, but it isn't useful for all people so it didn't make sense to
-       have any desktopManager enabled default.
+       <option>services.xserver.desktopManager.xterm</option> is now replaced by <option>services.xserver.desktopManager.xsession</option>.
+       Previously the xterm desktopManager was enabled when xserver was enabled, but it isn't useful for everyone and was confusing to new users.
+       <option>services.xserver.desktopManager.xsession</option> defaults to showing the user an error message describing how to configure a working X session.
      </para>
    </listitem>
    <listitem>
diff --git a/nixos/modules/services/x11/desktop-managers/xterm.nix b/nixos/modules/services/x11/desktop-managers/xterm.nix
index 1408df312950..62eefd6e0914 100644
--- a/nixos/modules/services/x11/desktop-managers/xterm.nix
+++ b/nixos/modules/services/x11/desktop-managers/xterm.nix
@@ -13,7 +13,7 @@ in
 
     services.xserver.desktopManager.xterm.enable = mkOption {
       type = types.bool;
-      default = (versionOlder config.system.stateVersion "19.09");
+      default = false;
       description = "Enable a xterm terminal as a desktop manager.";
     };
 
