From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pdf-quench: use poppler_gi from top-level
Date: Mon, 23 Apr 2018 18:39:52 +0000
Message-ID: <39379.patch.1478878caba8@nixpkgs.nixlore.dev>
In-Reply-To: <39379@nixpkgs.nixlore.dev>
References: <39379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39379/commits/1478878caba8c9c73780d3615cd1dea6a1686593
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/pdf-quench/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdf-quench/default.nix b/pkgs/applications/misc/pdf-quench/default.nix
index 291ab241b084..c567a7903b81 100644
--- a/pkgs/applications/misc/pdf-quench/default.nix
+++ b/pkgs/applications/misc/pdf-quench/default.nix
@@ -16,7 +16,7 @@ pythonPackages.buildPythonApplication rec {
     gtk3
     gobjectIntrospection
     goocanvas2
-    (poppler.override { introspectionSupport = true; })
+    poppler_gi
   ];
   propagatedBuildInputs = with pythonPackages; [ pygobject3 pypdf2 ];
 
