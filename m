From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Improve documentation, add release notes
Date: Mon, 19 Nov 2018 17:59:56 +0000
Message-ID: <50762.patch.1f892b411c2e@nixpkgs.nixlore.dev>
In-Reply-To: <50762@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762/commits/1f892b411c2e862f0ab25674e62a9e54b929923d
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-1903.xml | 9 +++++++++
 nixos/modules/services/networking/ntpd.nix | 2 ++
 2 files changed, 11 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-1903.xml b/nixos/doc/manual/release-notes/rl-1903.xml
index a1f715a3adf1..f802bc710e39 100644
--- a/nixos/doc/manual/release-notes/rl-1903.xml
+++ b/nixos/doc/manual/release-notes/rl-1903.xml
@@ -109,6 +109,15 @@
       without Syncthing resetting the permission on every start.
     </para>
    </listitem>
+   <listitem>
+    <para>
+      The <literal>ntp</literal> module now has sane default restrictions.
+      If you're relying on it being wide-open, you can set
+      <varname>services.ntp.restrictDefault</varname> and
+      <varname>services.ntp.restrictSource</varname> to
+      <literal>[]</literal>.
+    </para>
+   </listitem>
    <listitem>
     <para>
      Package <varname>rabbitmq_server</varname> is renamed to
diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
index 0fd4df114381..1cb72eb2a5dc 100644
--- a/nixos/modules/services/networking/ntpd.nix
+++ b/nixos/modules/services/networking/ntpd.nix
@@ -49,6 +49,7 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set by default.
+          As recommended by 6.5.1.1.3 "No" of http://support.ntp.org/bin/view/Support/AccessRestrictions
         '';
         default = [ "limited" "kod" "nomodify" "notrap" "noquery" "nopeer" ];
       };
@@ -57,6 +58,7 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set on source.
+          This allows peers to be added by ntpd from configured pool(s), but not by other means.
         '';
         default = [ "limited" "kod" "nomodify" "notrap" "noquery" ];
       };
