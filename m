From: =?utf-8?q?Na=C3=AFm_Camille_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/postgresql: improve EOL warning/error messages
Date: Wed, 30 Dec 2026 15:24:22 +0000
Message-ID: <609473.patch.02cd3c2dda3e@nixpkgs.nixlore.dev>
In-Reply-To: <609473@nixpkgs.nixlore.dev>
References: <609473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609473/commits/02cd3c2dda3e0e560561acf19632c26e4700f742
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous error message did not give any context or instructions.
The warning message was more informative, but it wasn't used, so users
were never warned.

I made both messages explicit and made postgresql 15 (the oldest
supported version) raise a warning.
---
 .../modules/services/databases/postgresql.nix | 30 ++++++++++++++-----
 1 file changed, 23 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index 83f43cd7e797..e40639fe9c0d 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -644,19 +644,35 @@ in
 
     services.postgresql.package =
       let
-        mkThrow = ver: throw "postgresql_${ver} was removed, please upgrade your postgresql version.";
+        common = ''
+          See
+            https://nixos.org/manual/nixos/stable/#module-services-postgres-upgrading
+          for instructions on how to upgrade, and
+            https://nixos.org/manual/nixos/stable/#module-services-postgres-versioning
+          for general information about postgresql versioning.
+        '';
+        mkThrow =
+          ver:
+          throw ''
+            `services.postgresql.package` is selected automatically by `system.stateVersion`.
+            For your state version, this is `postgresql_${ver}`, which has been removed
+            as EOL. Please upgrade your version of postgresql.
+
+            ${common}
+          '';
         mkWarn =
           ver:
           warn ''
-            The postgresql package is not pinned and selected automatically by
-            `system.stateVersion`. Right now this is `pkgs.postgresql_${ver}`, the
-            oldest postgresql version available and thus the next that will be
-            removed when EOL on the next stable cycle.
+            `services.postgresql.package` is selected automatically by `system.stateVersion`.
+            For your state version, this is `postgresql_${ver}`, the oldest postgresql
+            version available and thus the next that will be removed when EOL on the
+            next stable cycle. Consider upgrading now.
 
-            See also https://endoflife.date/postgresql
+            ${common}
           '';
         base =
           # XXX Don't forget to keep `defaultText` of `services.postgresql.package` up to date!
+          # XXX When removing the oldest version, don't forget to make the new oldest version a warning.
           if versionAtLeast config.system.stateVersion "26.11" then
             pkgs.postgresql_18
           else if versionAtLeast config.system.stateVersion "25.11" then
@@ -664,7 +680,7 @@ in
           else if versionAtLeast config.system.stateVersion "24.11" then
             pkgs.postgresql_16
           else if versionAtLeast config.system.stateVersion "23.11" then
-            pkgs.postgresql_15
+            mkWarn "15" pkgs.postgresql_15
           else if versionAtLeast config.system.stateVersion "22.05" then
             mkThrow "14"
           else if versionAtLeast config.system.stateVersion "21.11" then
