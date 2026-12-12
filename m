From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] postgresqlPackages.address_standardizer: init at 3.7.0
Date: Sat, 12 Dec 2026 01:50:08 +0000
Message-ID: <601126.patch.5eaf6f279e0e@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/5eaf6f279e0e95d8770ef4596dbae618f26c4461
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015008.YKBVV91qkRhuSFUD_tFcM7OboXUTg0GU5-8VTP-U99I@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 .../postgresql/ext/address_standardizer.nix   | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/servers/sql/postgresql/ext/address_standardizer.nix

diff --git a/pkgs/servers/sql/postgresql/ext/address_standardizer.nix b/pkgs/servers/sql/postgresql/ext/address_standardizer.nix
new file mode 100644
index 000000000000..d84e1b0e7325
--- /dev/null
+++ b/pkgs/servers/sql/postgresql/ext/address_standardizer.nix
@@ -0,0 +1,56 @@
+{
+  fetchFromGitHub,
+  lib,
+  pcre2,
+  postgresql,
+  postgresqlBuildExtension,
+  postgresqlTestExtension,
+}:
+
+postgresqlBuildExtension (finalAttrs: {
+  pname = "address_standardizer";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "postgis";
+    repo = "address_standardizer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-13kI9VmSCYDUy5fv3v/lA9K8uPf0aWOo4xAGCjJq648=";
+  };
+
+  buildInputs = [ pcre2 ];
+
+  # PostgreSQL treats ANY as a literal version. Expose both upstream upgrade
+  # scripts under the versions bundled with PostGIS 3.6.
+  postInstall = ''
+    for script in "$out"/share/postgresql/extension/*--ANY--*.sql; do
+      for version in 3.6.{0..4}; do
+        ln -sr "$script" "''${script/--ANY--/--$version--}"
+      done
+    done
+  '';
+
+  passthru.tests.extension = postgresqlTestExtension {
+    inherit (finalAttrs) finalPackage;
+    sql = ''
+      CREATE EXTENSION address_standardizer;
+      CREATE EXTENSION address_standardizer_data_us;
+    '';
+    asserts = [
+      {
+        query = "(standardize_address('us_lex', 'us_gaz', 'us_rules', '1 Devonshire Place, Boston, MA 02109')).house_num";
+        expected = "'1'";
+        description = "Standardize a US address using the supplied data";
+      }
+    ];
+  };
+
+  meta = {
+    description = "PostgreSQL extensions for parsing and standardizing addresses with US reference data";
+    homepage = "https://github.com/postgis/address_standardizer";
+    changelog = "https://github.com/postgis/address_standardizer/blob/v${finalAttrs.version}/NEWS.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.joshainglis ];
+    inherit (postgresql.meta) platforms;
+  };
+})
