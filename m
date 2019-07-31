From: "Changlin Li" <mail@changlinli.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Limit platforms to x86
Date: Wed, 31 Jul 2019 02:19:05 +0000
Message-ID: <65619.patch.5939b4331060@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619/commits/5939b43310602a2479cb39499db22cf7b700b568
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc doesn't seem to have the needed FPU flags for ARM architectures.
---
 pkgs/applications/science/logic/ls4/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/ls4/default.nix b/pkgs/applications/science/logic/ls4/default.nix
index 4b7cf6f6fcf9..31308456e76c 100644
--- a/pkgs/applications/science/logic/ls4/default.nix
+++ b/pkgs/applications/science/logic/ls4/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "A solver for temporal logic, in particular a PLTL-prover based on labelled superposition with partial model guidance. Based off of minisat";
     homepage = "https://github.com/quickbeam123/ls4";
     license = licenses.mit;
-    platforms = platforms.unix;
+    platforms = platforms.x86;
     maintainers = with maintainers; [changlinli];
   };
 }
