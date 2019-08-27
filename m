From: "Johan Thomsen" <jth@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubernetes: 1.13.9 -> 1.13.10
Date: Tue, 27 Aug 2019 08:30:30 +0000
Message-ID: <67551.patch.daccffddac62@nixpkgs.nixlore.dev>
In-Reply-To: <67551@nixpkgs.nixlore.dev>
References: <67551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67551/commits/daccffddac622d867c75ce5d93b4613495620207
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index e8adfb09ac11..a82808eb40b6 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -15,13 +15,13 @@ with lib;
 
 stdenv.mkDerivation rec {
   name = "kubernetes-${version}";
-  version = "1.13.9";
+  version = "1.13.10";
 
   src = fetchFromGitHub {
     owner = "kubernetes";
     repo = "kubernetes";
     rev = "v${version}";
-    sha256 = "0dnwxd38ixl5czv2g1qix3gfxmyh2ig0zbalgvc3lq9c57wd0yg8";
+    sha256 = "0x9blsc0pn77aiaaws45r1531jl29psgljq0l67kpw0bgppg5y7w";
   };
 
   buildInputs = [ removeReferencesTo makeWrapper which go rsync go-bindata ];
