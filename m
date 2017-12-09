From: "Brandon Elam Barker" <brandon.barker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Added LD_LIBRARY_PATH to nix-shell test env
Date: Sat, 09 Dec 2017 14:31:21 +0000
Message-ID: <32513.patch.2e064307022d@nixpkgs.nixlore.dev>
In-Reply-To: <32513@nixpkgs.nixlore.dev>
References: <32513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32513/commits/2e064307022d4c896c4b8cab4421dabbf3158ebe
X-GitHub-Login: bbarker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gurobi/gurobi-shell.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gurobi/gurobi-shell.nix b/pkgs/development/libraries/gurobi/gurobi-shell.nix
index c2dcfae4ee32..7d3b85412d40 100644
--- a/pkgs/development/libraries/gurobi/gurobi-shell.nix
+++ b/pkgs/development/libraries/gurobi/gurobi-shell.nix
@@ -13,5 +13,6 @@ in stdenv.mkDerivation  {
    export GUROBI_HOME="${myGurobi.out}/${gurobiPlatform}"
    export GUROBI_PATH="${myGurobi.out}/${gurobiPlatform}"
    export GRB_LICENSE_FILE="$HOME/gurobi.lic"
+   export LD_LIBRARY_PATH="${myGurobi.out}/linux64/lib"
   '';
-}  
\ No newline at end of file
+}
