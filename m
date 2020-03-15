From: "Tony Olagbaiye" <me@fron.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Override cl-ppcre for next-browser to version bump
Date: Sun, 15 Mar 2020 05:00:59 +0000
Message-ID: <82632.patch.f5cbaa1fe4fa@nixpkgs.nixlore.dev>
In-Reply-To: <82632@nixpkgs.nixlore.dev>
References: <82632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82632/commits/f5cbaa1fe4faa71a4a51e1eb6566805dcd3768ee
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/next/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/next/default.nix b/pkgs/applications/networking/browsers/next/default.nix
index d4726fab6511..839f96646b5f 100644
--- a/pkgs/applications/networking/browsers/next/default.nix
+++ b/pkgs/applications/networking/browsers/next/default.nix
@@ -39,7 +39,13 @@ stdenv.mkDerivation rec {
     cl-css
     cl-json
     cl-markup
-    cl-ppcre
+    (cl-ppcre.override rec {
+      version = "v2.1.1";
+      src = pkgs.fetchurl {
+        url = "https://github.com/edicl/cl-ppcre/archive/${version}.tar.gz";
+        sha256 = "1vsxv12hpzh5nz0vk0r0m915g7bai7v2iab5qpkdjj0nnxwi2qw9";
+      };
+    })
     cl-ppcre-unicode
     cl-prevalence
     closer-mop
