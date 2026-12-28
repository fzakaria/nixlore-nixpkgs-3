From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] rvgl-launcher: skip python metadata check
Date: Mon, 28 Dec 2026 00:56:12 +0000
Message-ID: <608285.patch.c7c21b144132@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/c7c21b144132db5c2e9a6e8c0de597b68b4d6a5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rv/rvgl-launcher/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/rv/rvgl-launcher/package.nix b/pkgs/by-name/rv/rvgl-launcher/package.nix
index d9c90c5ebbdf..9c2bd0a08348 100644
--- a/pkgs/by-name/rv/rvgl-launcher/package.nix
+++ b/pkgs/by-name/rv/rvgl-launcher/package.nix
@@ -13,6 +13,8 @@ let
     version = "0.1.23.1030a4-rev1";
     pyproject = true;
 
+    dontCheckPythonMetadata = true;
+
     src = fetchFromGitLab {
       owner = "re-volt";
       repo = "rvgl-launcher";
