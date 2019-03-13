From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] sway-beta: Use the upstream patch to fix the build failure
Date: Wed, 13 Mar 2019 21:51:01 +0000
Message-ID: <57601.patch.84853fa9d421@nixpkgs.nixlore.dev>
In-Reply-To: <57601@nixpkgs.nixlore.dev>
References: <57601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57601/commits/84853fa9d4210bfb2182fed6228540fbcd281988
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 12408341763b8f2f0f0a88001d9650313f6371d5)
---
 .../window-managers/sway/beta.nix             | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/window-managers/sway/beta.nix b/pkgs/applications/window-managers/sway/beta.nix
index 35f310f06db0..4aa3ee18cd21 100644
--- a/pkgs/applications/window-managers/sway/beta.nix
+++ b/pkgs/applications/window-managers/sway/beta.nix
@@ -19,17 +19,14 @@ stdenv.mkDerivation rec {
     sha256 = "09cndc2nl39d3l7g5634xp0pxcz60pvc5277mfw89r22mh0j78rx";
   };
 
-  # TODO: The following patch introduced a compiler warning which leads to a
-  # build failure (we'll revert it for now as this patch is not supposed to
-  # change any functionality):
-  patch-remove-unused-functions = fetchpatch {
-    url = "https://github.com/swaywm/sway/commit/2b70e8518b7327d29eec4f9593e9b8f4238cebfe.patch";
-    sha256 = "1bq1i8dzxwckahzna6s9swvhpj1c1ics14pc1f1jcxwya50lk1rz";
-  };
-
-  postPatch = ''
-    patch -p1 --reverse < ${patch-remove-unused-functions}
-  '';
+  patches = [
+    # Fix for a compiler warning that causes a build failure
+    # (see https://github.com/swaywm/sway/issues/3862):
+    (fetchpatch {
+      url = "https://github.com/swaywm/sway/commit/bcde298a719f60b9913133dbd2a169dedbc8dd7d.patch";
+      sha256 = "0r583nmqvq43ib93yv6flw8pj833v32lbs0q0xld56s3rnzvvdcp";
+    })
+  ];
 
   nativeBuildInputs = [
     pkgconfig meson ninja
