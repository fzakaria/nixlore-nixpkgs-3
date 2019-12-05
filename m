From: "Markus Schneider" <mschneider@linkdot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: add option to make systemd timer persistent
Date: Thu, 05 Dec 2019 18:47:19 +0000
Message-ID: <75056.patch.3cf535c18734@nixpkgs.nixlore.dev>
In-Reply-To: <75056@nixpkgs.nixlore.dev>
References: <75056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75056/commits/3cf535c18734d4990341cb381827b23026a182e8
X-GitHub-Login: feijoas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgbackup.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 10d42325a6b1..59541eab72f9 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -250,6 +250,18 @@ in {
             '';
           };
 
+          persistent = mkOption {
+            type = types.bool;
+            description = ''
+              Set the <literal>Persistent</literal> option for the
+              <citerefentry><refentrytitle>systemd.timer</refentrytitle>
+              <manvolnum>5</manvolnum></citerefentry>
+              which triggers the backup immediately if the last trigger 
+              was missed (e.g. if the system was powered down).
+            '';
+            default = false;
+          };
+
           user = mkOption {
             type = types.str;
             description = ''
@@ -621,6 +633,10 @@ in {
         # A repo named "foo" is mapped to systemd.services.borgbackup-repo-foo
         // mapAttrs' mkRepoService repos;
 
+      systemd.timers = mapAttrs' (name: cfg: 
+        nameValuePair "borgbackup-job-${name}"
+        { timerConfig.Persistent = cfg.persistent; }) jobs;
+
       users = mkMerge (mapAttrsToList mkUsersConfig repos);
 
       environment.systemPackages = with pkgs; [ borgbackup ];
