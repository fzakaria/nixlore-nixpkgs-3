From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sacrifice: fix runtime on darwin
Date: Wed, 25 Apr 2018 18:59:52 +0000
Message-ID: <39503.patch.c1f45f76ad0c@nixpkgs.nixlore.dev>
In-Reply-To: <39503@nixpkgs.nixlore.dev>
References: <39503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39503/commits/c1f45f76ad0c84f4e5a3f968de08f97c2150f9ac
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/physics/sacrifice/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/science/physics/sacrifice/default.nix b/pkgs/applications/science/physics/sacrifice/default.nix
index d6aeeedc086d..99d6df77f853 100644
--- a/pkgs/applications/science/physics/sacrifice/default.nix
+++ b/pkgs/applications/science/physics/sacrifice/default.nix
@@ -27,6 +27,10 @@ stdenv.mkDerivation rec {
     "--with-pythia=${pythia}"
   ];
 
+  postInstall = stdenv.lib.optionalString stdenv.isDarwin ''
+    install_name_tool -add_rpath ${pythia}/lib "$out"/bin/run-pythia
+  '';
+
   enableParallelBuilding = true;
 
   meta = {
