From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Further documentation improvements
Date: Mon, 19 Nov 2018 17:59:58 +0000
Message-ID: <50762.patch.7b8b53938bd2@nixpkgs.nixlore.dev>
In-Reply-To: <50762@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762/commits/7b8b53938bd21f174a52ec77c6cd2fefb8205982
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml |  3 ++-
 nixos/modules/services/networking/ntpd.nix | 20 ++++++++++++--------
 2 files changed, 14 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index f802bc710e39..2b6207060366 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -112,7 +112,8 @@
    <listitem>
     <para>
       The <literal>ntp</literal> module now has sane default restrictions.
-      If you're relying on it being wide-open, you can set
+      If you're relying on the previous defaults, which permitted all queries
+      and commands from all firewall-permitted sources, you can set
       <varname>services.ntp.restrictDefault</varname> and
       <varname>services.ntp.restrictSource</varname> to
       <literal>[]</literal>.
diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
index d2e4c8e3745d..588d1c6edb07 100644
--- a/nixos/modules/services/networking/ntpd.nix
+++ b/nixos/modules/services/networking/ntpd.nix
@@ -40,9 +40,11 @@ in
       enable = mkOption {
         default = false;
         description = ''
-          Whether to synchronise your machine's time using ntpd.
-
-          Disables systemd.timesyncd if enabled.
+          Whether to synchronise your machine's time using ntpd, as a peer in
+          the NTP network.
+          </para>
+          <para>
+          Disables <literal>systemd.timesyncd</literal> if enabled.
         '';
       };
 
@@ -50,10 +52,11 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set by default.
-
+          </para>
+          <para>
           The default flags prevent external hosts from using ntpd as a DDoS
-          reflector, seting system time, and querying OS/ntpd version.
-          As recommended by 6.5.1.1.3 "No" of
+          reflector, setting system time, and querying OS/ntpd version. As
+          recommended in section 6.5.1.1.3, answer "No" of
           http://support.ntp.org/bin/view/Support/AccessRestrictions
         '';
         default = [ "limited" "kod" "nomodify" "notrap" "noquery" "nopeer" ];
@@ -63,7 +66,8 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set on source.
-
+          </para>
+          <para>
           The default flags allow peers to be added by ntpd from configured
           pool(s), but not by other means.
         '';
@@ -80,7 +84,7 @@ in
       extraFlags = mkOption {
         type = types.listOf types.str;
         description = "Extra flags passed to the ntpd command.";
-        example = ''[ "--interface=eth0" ]'';
+        example = literalExample ''[ "--interface=eth0" ]'';
         default = [];
       };
 
