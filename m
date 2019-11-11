From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos-shell:added nixos-container dependency
Date: Mon, 11 Nov 2019 01:19:55 +0000
Message-ID: <73192.patch.a7fb9badb793@nixpkgs.nixlore.dev>
In-Reply-To: <73192@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192/commits/a7fb9badb793b4983960d6e2c2ecbe9d7cdd87d0
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixos-shell/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nixos-shell/default.nix b/pkgs/tools/package-management/nixos-shell/default.nix
index 4ddc282b0d09..7511db56a7a1 100644
--- a/pkgs/tools/package-management/nixos-shell/default.nix
+++ b/pkgs/tools/package-management/nixos-shell/default.nix
@@ -1,4 +1,4 @@
-{stdenv, go, fetchFromGitHub}:
+{stdenv, go, fetchFromGitHub, nixos-container}:
 
 stdenv.mkDerivation rec{
   pname = "nixos-shell";
@@ -11,6 +11,7 @@ stdenv.mkDerivation rec{
     sha256 = "1sjp9vawybiqr4pa6aryqgz17vixnywml17x4maiirw11v4marhb";
   };
   buildInputs = [ go ];
+  propagatedBuildInputs = [ nixos-container ];
   phases = [ "buildPhase" ];
   buildPhase =
     ''
