From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] treewide: Mass replace 'sqlite}/bin' to refer to the correct outputs
Date: Mon, 11 Apr 2016 00:14:29 +0000
Message-ID: <14584.patch.783ec6fdcb0e@nixpkgs.nixlore.dev>
In-Reply-To: <14584@nixpkgs.nixlore.dev>
References: <14584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14584/commits/783ec6fdcb0e4cc6838a143043e3d73ac6641914
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gammu-smsd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gammu-smsd.nix b/nixos/modules/services/misc/gammu-smsd.nix
index 91047ead4364..2d406b634437 100644
--- a/nixos/modules/services/misc/gammu-smsd.nix
+++ b/nixos/modules/services/misc/gammu-smsd.nix
@@ -228,7 +228,7 @@ in {
         '')
       + optionalString (service == "sql" && sql.driver == "sqlite") ''
          cat "${gammuPackage}/${initDBDir}/sqlite.sql" \
-         | ${pkgs.sqlite}/bin/sqlite3 ${sql.database}
+         | ${pkgs.sqlite.bin}/bin/sqlite3 ${sql.database}
         ''
       + (let execPsql = extraArgs: concatStringsSep " " [
           (optionalString (sql.password != null) "PGPASSWORD=${sql.password}")
