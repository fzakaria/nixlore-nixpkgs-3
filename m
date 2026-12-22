From: "Jan" <jan.a.mueller@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] postgresqlPackages.timescaledb: dont leak build host kernel version into the build output
Date: Tue, 22 Dec 2026 09:47:26 +0000
Message-ID: <605934.patch.c597f6184a03@nixpkgs.nixlore.dev>
In-Reply-To: <605934@nixpkgs.nixlore.dev>
References: <605934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605934/commits/c597f6184a03bc1afc381ca182eba75c9f35cef1
X-GitHub-Login: raumfisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222094726.jhIUbpNYshxCsITvr5l5PnQ7HzNziirrAD0tqQx3Pd4@z>

---
 pkgs/servers/sql/postgresql/ext/timescaledb.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/timescaledb.nix b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
index 9a4fbbcf5279..7e542db3c433 100644
--- a/pkgs/servers/sql/postgresql/ext/timescaledb.nix
+++ b/pkgs/servers/sql/postgresql/ext/timescaledb.nix
@@ -33,6 +33,8 @@ postgresqlBuildExtension (finalAttrs: {
     (lib.cmakeBool "REGRESS_CHECKS" false)
     (lib.cmakeBool "TAP_CHECKS" false)
     (lib.cmakeBool "APACHE_ONLY" (!enableUnfree))
+    # Don't leak the kernel version of the build host into the output:
+    (lib.cmakeFeature "CMAKE_SYSTEM_VERSION" "")
   ];
 
   # Fix the install phase which tries to install into the pgsql extension dir,
