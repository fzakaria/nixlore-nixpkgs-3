From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-apputils: enable for py3k
Date: Sun, 11 Dec 2016 17:56:14 +0000
Message-ID: <21079.patch.f39eb42eea3c@nixpkgs.nixlore.dev>
In-Reply-To: <21079@nixpkgs.nixlore.dev>
References: <21079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21079/commits/f39eb42eea3c9a306714bc1e6d8f7ff55e6acfb9
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No apparent reason for it being disabled per #21061. I guess we'll find
out if there was a reason.
---
 pkgs/top-level/python-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7a8a9cc1cfde..8715824bde48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12194,7 +12194,6 @@ in {
 
   google_apputils = buildPythonPackage rec {
     name = "google-apputils-0.4.1";
-    disabled = isPy3k;
 
     src = pkgs.fetchurl {
       url = "mirror://pypi/g/google-apputils/${name}.tar.gz";
