From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-postgres-extra: allow newer python-dateutil
Date: Mon, 14 Dec 2026 21:30:21 +0000
Message-ID: <602502.patch.1c387359832d@nixpkgs.nixlore.dev>
In-Reply-To: <602502@nixpkgs.nixlore.dev>
References: <602502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602502/commits/1c387359832d6e7019dc834fbcb43665d3f83fe6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
