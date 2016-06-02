From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] goPackages.missinggo-nofilesystem: init at e40875155efce3d98562ca9e265e152c364ada3e
Date: Thu, 02 Jun 2016 00:11:58 +0000
Message-ID: <15914.patch.b86b9d547c2e@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/b86b9d547c2e834b752ccfef4c198d738387125f
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 7e3986bf28da..32f92c859ab2 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2314,6 +2314,20 @@ let
     sha256 = "0f79mdzn1p9x1yfr1psy5jpbayb12wfwwzsa4g98rnxlp6q7znsv";
   };
 
+  # filesystem removed because it causes a circular dependency with tagflag
+  missinggo-nofilesystem = buildFromGitHub rec {
+    rev    = "e40875155efce3d98562ca9e265e152c364ada3e";
+    owner  = "anacrolix";
+    repo   = "missinggo";
+    sha256 = "1p1qgnb430dz84d2395i6417jqnlvrx9zwg9rq1ri8d5v7dif4fg";
+    postPatch = ''
+      rm -rf cmd/filecache
+    '';
+    propagatedBuildInputs = [
+      roaring iter btree docopt-go envpprof go-humanize b goskiplist
+    ];
+  };
+
   envpprof = buildFromGitHub rec {
     rev    = "0383bfe017e02efb418ffd595fc54777a35e48b0";
     owner  = "anacrolix";
