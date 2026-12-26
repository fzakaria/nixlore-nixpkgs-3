From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] h5glance: fix build
Date: Sat, 26 Dec 2026 20:12:04 +0000
Message-ID: <607749.patch.3e49b428b0af@nixpkgs.nixlore.dev>
In-Reply-To: <607749@nixpkgs.nixlore.dev>
References: <607749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607749/commits/3e49b428b0af38320bcac58c4340d5a6e769a178
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h5/h5glance/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/h5/h5glance/package.nix b/pkgs/by-name/h5/h5glance/package.nix
index e8d0fd906035..bb5a12110126 100644
--- a/pkgs/by-name/h5/h5glance/package.nix
+++ b/pkgs/by-name/h5/h5glance/package.nix
@@ -20,6 +20,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     python3.pkgs.flit-core
   ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   dependencies = with python3.pkgs; [
     h5py
     htmlgen
