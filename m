From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lightdm: split outputs
Date: Thu, 30 Aug 2018 22:23:59 +0000
Message-ID: <45823.patch.cc424308df11@nixpkgs.nixlore.dev>
In-Reply-To: <45823@nixpkgs.nixlore.dev>
References: <45823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45823/commits/cc424308df11e7925109ae3f0299f0179302da49
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/display-managers/lightdm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
index 6947a010a0ef..bec07ac2d506 100644
--- a/pkgs/applications/display-managers/lightdm/default.nix
+++ b/pkgs/applications/display-managers/lightdm/default.nix
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   name = "${pname}-${version}";
 
+  outputs = [ "out" "dev" ];
+
   src = fetchFromGitHub {
     owner = "CanonicalLtd";
     repo = pname;
