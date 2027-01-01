From: "Jonas Franke" <info@jonasfranke.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jinja2-cli: update to v1.1.1
Date: Fri, 01 Jan 2027 12:06:57 +0000
Message-ID: <610124.patch.831540cedcf3@nixpkgs.nixlore.dev>
In-Reply-To: <610124@nixpkgs.nixlore.dev>
References: <610124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610124/commits/831540cedcf3fffc4dfcf2b462a0eee8240eb187
X-GitHub-Login: JonasFranke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jinja2-cli/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ji/jinja2-cli/package.nix b/pkgs/by-name/ji/jinja2-cli/package.nix
index 88b8e63d37d6..28880c5b5af8 100644
--- a/pkgs/by-name/ji/jinja2-cli/package.nix
+++ b/pkgs/by-name/ji/jinja2-cli/package.nix
@@ -14,26 +14,20 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "jinja2-cli";
-  version = "1.0.1";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mattrobenolt";
     repo = "jinja2-cli";
     rev = "v${version}";
-    hash = "sha256-VEAJ/HHAtWd2QqZLm32mIf0YwQ67weum1sI47sKz3Hs=";
+    hash = "sha256-hmOWWkMnaf5GF8tVB3qVv/GGG4CgNlOSB2Dy3NFdj8w=";
   };
 
   build-system = [
     python3Packages.uv-build
   ];
 
-  # Upstream pins uv_build version
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.0,<0.10.0" "uv_build"
-  '';
-
   nativeCheckInputs = [
     python3Packages.pytestCheckHook
   ];
