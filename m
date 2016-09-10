From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] kdesvn: md5->sha256
Date: Sat, 10 Sep 2016 18:13:43 +0000
Message-ID: <18488.patch.f7c0a9c9ccbe@nixpkgs.nixlore.dev>
In-Reply-To: <18488@nixpkgs.nixlore.dev>
References: <18488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18488/commits/f7c0a9c9ccbe8fe36cbcd9aaae72db8e5266d845
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/kdesvn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/kdesvn/default.nix b/pkgs/applications/version-management/kdesvn/default.nix
index a3301d8acffc..d4c67776b529 100644
--- a/pkgs/applications/version-management/kdesvn/default.nix
+++ b/pkgs/applications/version-management/kdesvn/default.nix
@@ -8,8 +8,8 @@ stdenv.mkDerivation rec {
   name = "kdesvn-1.6.0";
 
   src = fetchurl rec {
-    url = "http://pkgs.fedoraproject.org/repo/pkgs/kdesvn/${name}.tar.bz2/${md5}/${name}.tar.bz2";
-    md5 = "7e6adc98ff4777a06d5752d3f2b58fa3";
+    url = "http://pkgs.fedoraproject.org/repo/pkgs/kdesvn/${name}.tar.bz2/7e6adc98ff4777a06d5752d3f2b58fa3/${name}.tar.bz2";
+    sha256 = "15hg6xyx5rqldfhi1yhq5ss15y6crm2is3zqm680z0bndcj6ys05";
   };
 
   prePatch = ''
