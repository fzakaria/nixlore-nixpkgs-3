From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] krename: fix homepage and *minor* style changes
Date: Wed, 10 Apr 2019 13:34:07 +0000
Message-ID: <59265.patch.102d67b6f4c9@nixpkgs.nixlore.dev>
In-Reply-To: <59265@nixpkgs.nixlore.dev>
References: <59265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59265/commits/102d67b6f4c93b18a477742cc69af210116a2b66
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/krename/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/misc/krename/default.nix b/pkgs/applications/misc/krename/default.nix
index 52233ad2f2f4..8b6b7741c7df 100644
--- a/pkgs/applications/misc/krename/default.nix
+++ b/pkgs/applications/misc/krename/default.nix
@@ -17,15 +17,17 @@ in mkDerivation rec {
     sha256 = "136j1dkqrhv458rjh5v3vzjhvq6dhz7k79zk6mmx8zvqacc7cq8a";
   };
 
+  buildInputs = [ taglib exiv2 podofo ];
+
+  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
+
+  propagatedBuildInputs = [ kconfig kcrash kinit kjsembed ];
+
   meta = with lib; {
-    homepage = http://www.krename.net;
     description = "A powerful batch renamer for KDE";
+    homepage = https://kde.org/applications/utilities/krename/;
     license = licenses.gpl2;
-    inherit (kconfig.meta) platforms;
     maintainers = with maintainers; [ peterhoeg ];
+    inherit (kconfig.meta) platforms;
   };
-
-  buildInputs = [ taglib exiv2 podofo ];
-  nativeBuildInputs = [ extra-cmake-modules kdoctools wrapGAppsHook ];
-  propagatedBuildInputs = [ kconfig kcrash kinit kjsembed ];
 }
