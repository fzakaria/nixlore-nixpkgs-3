From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bottombar: relax flit-core build-system
Date: Tue, 29 Dec 2026 17:16:11 +0000
Message-ID: <609025.patch.4e73213f2f7f@nixpkgs.nixlore.dev>
In-Reply-To: <609025@nixpkgs.nixlore.dev>
References: <609025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609025/commits/4e73213f2f7f6c61bd06b72709a0f5ed28fe054a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bottombar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/bottombar/default.nix b/pkgs/development/python-modules/bottombar/default.nix
index 39d5e092373d..99aee0075bf7 100644
--- a/pkgs/development/python-modules/bottombar/default.nix
+++ b/pkgs/development/python-modules/bottombar/default.nix
@@ -19,6 +19,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ flit-core ];
 
+  pythonRelaxBuildSystem = [ "flit-core" ];
+
   # The package only has some "interactive" tests where a user must check for
   # the correct output and hit enter after every check
   doCheck = false;
