From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.django-postgres-extra: allow newer python-dateutil
Date: Sat, 12 Dec 2026 15:20:20 +0000
Message-ID: <601400.patch.1c387359832d@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/1c387359832d6e7019dc834fbcb43665d3f83fe6
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152020.UT3mxT7dzRzeOC-B35ubIgvGGU0AzsA4s7AEKkjadxo@z>

---
 .../python-modules/django-postgres-extra/default.nix          | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/django-postgres-extra/default.nix b/pkgs/development/python-modules/django-postgres-extra/default.nix
index f0cf350ff370..e279ef097193 100644
--- a/pkgs/development/python-modules/django-postgres-extra/default.nix
+++ b/pkgs/development/python-modules/django-postgres-extra/default.nix
@@ -38,6 +38,10 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
+  pythonRelaxDeps = [
+    "python-dateutil" # https://github.com/SectorLabs/django-postgres-extra/pull/302
+  ];
+
   nativeCheckInputs = [
     dj-database-url
     freezegun
