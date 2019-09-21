From: "danbst" <abcz2.uprola@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/postgresql: switch default 9.6 -> 11
Date: Sat, 21 Sep 2019 07:29:59 +0000
Message-ID: <69194.patch.fb863fceeace@nixpkgs.nixlore.dev>
In-Reply-To: <69194@nixpkgs.nixlore.dev>
References: <69194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69194/commits/fb863fceeace07cf4ce8632ccdce6f3614ff9a9d
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is designed for 19.09 release.
---
 nixos/doc/manual/release-notes/rl-1909.xml      | 7 +++++++
 nixos/modules/services/databases/postgresql.nix | 3 ++-
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-1909.xml b/nixos/doc/manual/release-notes/rl-1909.xml
index 58ab7207f533..9aa992766a2f 100644
--- a/nixos/doc/manual/release-notes/rl-1909.xml
+++ b/nixos/doc/manual/release-notes/rl-1909.xml
@@ -33,6 +33,13 @@
      PHP 7.1 is no longer supported due to upstream not supporting this version for the entire lifecycle of the 19.09 release.
     </para>
    </listitem>
+   <listitem>
+    <para>
+     Postgresql for NixOS service now defaults to v11. <literal>pkgs.postgresql</literal> is still 9.6, but
+     may be updated in future release. To prevent future update problems replace <literal>pkgs.postgresql</literal>
+     with an explicitly versioned <literal>pkgs.postgresql_9_6</literal>.
+    </para>
+   </listitem>
    <listitem>
      <para>
        The binfmt module is now easier to use. Additional systems can
diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 7bba4dacddcc..a19eb820a9c3 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -226,7 +226,8 @@ in
       # Note: when changing the default, make it conditional on
       # ‘system.stateVersion’ to maintain compatibility with existing
       # systems!
-      mkDefault (if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql_9_6
+      mkDefault (if versionAtLeast config.system.stateVersion "19.09" then pkgs.postgresql_11
+            else if versionAtLeast config.system.stateVersion "17.09" then pkgs.postgresql_9_6
             else if versionAtLeast config.system.stateVersion "16.03" then pkgs.postgresql_9_5
             else throw "postgresql_9_4 was removed, please upgrade your postgresql version.");
 
