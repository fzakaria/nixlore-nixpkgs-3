From: "sephi" <sephi@nibelheim.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.wagtail-localize: fix build
Date: Fri, 01 Jan 2027 20:34:43 +0000
Message-ID: <610273.patch.4b16153399eb@nixpkgs.nixlore.dev>
In-Reply-To: <610273@nixpkgs.nixlore.dev>
References: <610273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610273/commits/4b16153399ebe3b86e04913cd935d91b0fed5e59
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail-localize/default.nix            | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/wagtail-localize/default.nix b/pkgs/development/python-modules/wagtail-localize/default.nix
index 6aaa8ed8b104..1a372e67102c 100644
--- a/pkgs/development/python-modules/wagtail-localize/default.nix
+++ b/pkgs/development/python-modules/wagtail-localize/default.nix
@@ -87,6 +87,13 @@ buildPythonPackage rec {
     cp -r ${assets}/src/wagtail_localize/static src/wagtail_localize/
   '';
 
+  # TODO: Remove once https://github.com/wagtail/wagtail-localize/pull/985 has
+  # been merged
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'flit_core >=3.11,<4' 'flit_core'
+  '';
+
   checkPhase = ''
     runHook preCheck
 
