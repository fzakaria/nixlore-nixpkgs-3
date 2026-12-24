From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] nixos/i18n: set SYSTEMD_LOCALE_DIRECTORY to /run/current-system/sw/lib/locale
Date: Thu, 24 Dec 2026 09:06:07 +0000
Message-ID: <606823.patch.a374d3279e23@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/a374d3279e23293297e347762269e5e58fd4cbd2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090607.GOYeNFzKfO-dbG1CI6pphkEnzUe8OOBxVW30YIdscmM@z>

---
 nixos/modules/config/i18n.nix   | 2 ++
 nixos/tests/systemd-localed.nix | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/nixos/modules/config/i18n.nix b/nixos/modules/config/i18n.nix
index 5b9d862db823..fa1c7f647d21 100644
--- a/nixos/modules/config/i18n.nix
+++ b/nixos/modules/config/i18n.nix
@@ -199,6 +199,7 @@ in
 
     environment.sessionVariables = {
       LOCALE_ARCHIVE = "/run/current-system/sw/lib/locale/locale-archive";
+      SYSTEMD_LOCALE_DIRECTORY = "/run/current-system/sw/lib/locale";
     }
     # When imperative, leave LANG/LC_* to pam_systemd so /etc/set-environment
     # does not override what localectl wrote to /etc/locale.conf.
@@ -211,6 +212,7 @@ in
 
     systemd.globalEnvironment = lib.mkIf (cfg.glibcLocales != null && cfg.supportedLocales != [ ]) {
       LOCALE_ARCHIVE = "${cfg.glibcLocales}/lib/locale/locale-archive";
+      SYSTEMD_LOCALE_DIRECTORY = "${cfg.glibcLocales}/lib/locale";
     };
 
     # ‘/etc/locale.conf’ is used by systemd.
diff --git a/nixos/tests/systemd-localed.nix b/nixos/tests/systemd-localed.nix
index 308d90122868..48ed518f36fe 100644
--- a/nixos/tests/systemd-localed.nix
+++ b/nixos/tests/systemd-localed.nix
@@ -19,5 +19,8 @@
 
     status, stdout = machine.execute("localectl")
     t.assertIn("X11 Layout: jp", stdout)
+
+    status, stdout = machine.execute("localectl list-locales")
+    t.assertIn("en_US.UTF-8", stdout)
   '';
 }
