From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codimd: js-sequence-diagrams: use git source rather than the NPM tarball
Date: Mon, 08 Apr 2019 23:07:52 +0000
Message-ID: <59194.patch.c68bc1821395@nixpkgs.nixlore.dev>
In-Reply-To: <59194@nixpkgs.nixlore.dev>
References: <59194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59194/commits/c68bc182139571de9d9ce1f9136c727544e298bf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems as NPM just removed the tarballs of the unpublished package,
hence `codimd` isn't buildable. The sources for the package are
available on github[1] and fix the build.

For further information about the `js-sequence-diagrams` workarounds,
please refer to 5feec424de6bb9596880a778bb608f0cb5d1c570.

[1] https://github.com/Moeditor/js-sequence-diagrams
---
 .../web-apps/codimd/js-sequence-diagrams/default.nix      | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix b/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
index ea2ef17db5f3..04dc2d6054a3 100644
--- a/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
+++ b/pkgs/servers/web-apps/codimd/js-sequence-diagrams/default.nix
@@ -11,9 +11,11 @@ in
     name = "js-sequence-diagrams";
     packageName = "js-sequence-diagrams";
     version = "1000000.0.6";
-    src = pkgs.fetchurl {
-      url = "https://registry.npmjs.org/js-sequence-diagrams/-/js-sequence-diagrams-1000000.0.6.tgz";
-      sha1 = "e95db01420479c5ccbc12046af1da42fde649e5c";
+    src = pkgs.fetchFromGitHub {
+      owner = "Moeditor";
+      repo = "js-sequence-diagrams";
+      rev = "4d46bc6229a3f93c9bcad561cab4924034f5456d";
+      sha256 = "09ri5cx5yq87p3nla06gs0xb2gifmsy0xhs0s5524xr4ya6pnivv";
     };
     dependencies = [ ];
     dontNpmInstall = true;
