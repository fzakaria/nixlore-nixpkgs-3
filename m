From: "Albert Peschar" <albert@peschar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] django_tagging_0_3: remove
Date: Tue, 15 Aug 2017 14:21:48 +0000
Message-ID: <28297.patch.35a7a326dd7a@nixpkgs.nixlore.dev>
In-Reply-To: <28297@nixpkgs.nixlore.dev>
References: <28297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28297/commits/35a7a326dd7a8c4bc4fd5eee665c573269b8acff
X-GitHub-Login: apeschar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6274265c79ab..9d0406d09d7b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8977,16 +8977,6 @@ in {
 
   django_tagging = callPackage ../development/python-modules/django_tagging { };
 
-  django_tagging_0_3 = self.django_tagging.overrideAttrs (attrs: rec {
-    name = "django-tagging-0.3.6";
-
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/d/django-tagging/${name}.tar.gz";
-      sha256 = "03zlbq13rydfh28wh0jk3x3cjk9x6jjmqnx1i3ngjmfwbxf8x6j1";
-    };
-    propagatedBuildInputs = with self; [ django ];
-  });
-
   django_classytags = buildPythonPackage rec {
     name = "django-classy-tags-${version}";
     version = "0.6.1";
