From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] postgresqlPackages.postgis_tiger_geocoder: init at 2025.2
Date: Sat, 12 Dec 2026 01:50:09 +0000
Message-ID: <601126.patch.8d3a68ce8103@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/8d3a68ce8103afeb4742fa5fbf693fc9f726f217
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015009.nOW-qhlUUGUSOuVAwPxmvkumXVmuH1yjpAiPygAVnSU@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 .../postgresql/ext/postgis_tiger_geocoder.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/postgis_tiger_geocoder.nix

diff --git a/pkgs/servers/sql/postgresql/ext/postgis_tiger_geocoder.nix b/pkgs/servers/sql/postgresql/ext/postgis_tiger_geocoder.nix
new file mode 100644
index 000000000000..d05841c5971b
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/postgis_tiger_geocoder.nix
@@ -0,0 +1,46 @@
+{
+  fetchurl,
+  lib,
+  perl,
+  postgresql,
+  postgresqlBuildExtension,
+  postgresqlTestExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "postgis_tiger_geocoder";
+  version = "2025.2";
+
+  src = fetchurl {
+    url = "https://download.osgeo.org/postgis/source/postgis_tiger_geocoder/postgis_tiger_geocoder-${finalAttrs.version}.tar.gz";
+    hash = "sha256-wzz7+0B4Xbh1Sja+ZgYOjQI3c+fhvo+4piK7PEjbn1Q=";
+  };
+
+  nativeBuildInputs = [ perl ];
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    withPackages = [ "postgis" ];
+    sql = ''
+      CREATE EXTENSION postgis_tiger_geocoder CASCADE;
+      SET search_path = public, tiger;
+    '';
+    asserts = [
+      {
+        query = "(normalize_address('1 Devonshire Place, Boston, MA 02109')).zip";
+        expected = "'02109'";
+        description = "Normalize an address without loading census data";
+      }
+    ];
+  };
+
+  meta = {
+    description = "Geocoder and reverse geocoder for PostGIS using US Census TIGER data";
+    homepage = "https://gitea.osgeo.org/postgis/postgis_tiger_geocoder";
+    changelog = "https://gitea.osgeo.org/postgis/postgis_tiger_geocoder/src/tag/${finalAttrs.version}/NEWS.md";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.joshainglis ];
+    inherit (postgresql.meta) platforms;
+    broken = lib.versionOlder postgresql.version "16";
+  };
+})
