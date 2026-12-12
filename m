From: "Josha Ahern" <joshainglis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] doc/release-notes: explain how to migrate the split PostGIS extensions
Date: Sat, 12 Dec 2026 01:50:11 +0000
Message-ID: <601126.patch.af3c2afc8412@nixpkgs.nixlore.dev>
In-Reply-To: <601126@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126/commits/af3c2afc841296b2c90619ef8966e37ceca83f05
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212015011.csmerj91ay-a9ZJkIGTU2qdc69l7mL0NJvk-Wj5KU3Y@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 doc/release-notes/rl-2705.section.md | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index d4043f9009a4..7f926991d23f 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -20,10 +20,11 @@
   See the [release notes](https://github.com/pimalaya/comodoro/releases/tag/v3.0.0) and the [migration guide](https://github.com/pimalaya/comodoro/blob/v3.0.0/MIGRATION.md).
 
 - `postgresqlPackages.postgis` has been updated from 3.6.4 to [3.7.0](https://postgis.net/2026/10/PostGIS-3.7.0/).
-  PostGIS no longer bundles `address_standardizer`, `address_standardizer_data_us` or `postgis_tiger_geocoder`.
-  If your databases use these extensions, install them separately before upgrading.
-  Topology building functions now treat a tolerance of `0` as zero.
-  Pass `-1` to use the topology's precision.
+  PostGIS no longer bundles the address standardizer or TIGER geocoder.
+  If you use `address_standardizer` or `address_standardizer_data_us`, add `postgresqlPackages.address_standardizer` to your PostgreSQL extensions.
+  If you use `postgis_tiger_geocoder`, add `postgresqlPackages.postgis_tiger_geocoder`.
+  The geocoder requires PostgreSQL 16 or later, so upgrade PostgreSQL first if you use it on PostgreSQL 15.
+  After restarting PostgreSQL, run `ALTER EXTENSION postgis UPDATE;` in each affected database, then `ALTER EXTENSION <name> UPDATE;` for each of the separately packaged extensions you use.
 
 - `dotnet-{sdk,runtime,aspnetcore}` have been updated from version 8 to 10, to match the current LTS release.
 
