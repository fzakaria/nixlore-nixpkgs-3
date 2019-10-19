From: "Evils" <evils.devils@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] krita: doInstallCheck = true;
Date: Sat, 19 Oct 2019 01:51:14 +0000
Message-ID: <71376.patch.3dca1b40f34a@nixpkgs.nixlore.dev>
In-Reply-To: <71376@nixpkgs.nixlore.dev>
References: <71376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71376/commits/3dca1b40f34a0c211230390f1d89d700d159a751
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks to clever on IRC
---
 pkgs/applications/graphics/krita/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
index 30f7739167ca..2f647e1d4e6f 100644
--- a/pkgs/applications/graphics/krita/default.nix
+++ b/pkgs/applications/graphics/krita/default.nix
@@ -36,6 +36,8 @@ mkDerivation rec {
     "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
   ];
 
+  doInstallCheck = true;
+
   postInstall = ''
     for i in $out/bin/*; do
       wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
