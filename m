From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] peru: python 3.3 and 3.4 support is deprecated
Date: Tue, 25 Dec 2018 05:24:20 +0000
Message-ID: <52812.patch.12fd90515972@nixpkgs.nixlore.dev>
In-Reply-To: <52812@nixpkgs.nixlore.dev>
References: <52812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52812/commits/12fd905159728d92641338deb391316252aae25f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/buildinspace/peru/commit/42e5dfdc4ea5389e0599047167c0135659e4640a
---
 pkgs/applications/version-management/peru/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/version-management/peru/default.nix b/pkgs/applications/version-management/peru/default.nix
index 2fd23d5766e3..8b68dddfceb4 100644
--- a/pkgs/applications/version-management/peru/default.nix
+++ b/pkgs/applications/version-management/peru/default.nix
@@ -1,9 +1,11 @@
 { stdenv, fetchFromGitHub, python3Packages }:
 
 python3Packages.buildPythonApplication rec {
-  name = "peru-${version}";
+  pname = "peru";
   version = "1.2.0";
 
+  disabled = python3Packages.pythonOlder "3.5";
+
   src = fetchFromGitHub {
     owner = "buildinspace";
     repo = "peru";
