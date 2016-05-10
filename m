From: "Sumit Vij" <sumit.vij@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] goPackages.gopsutil: init at 1.0.0
Date: Tue, 10 May 2016 01:07:31 +0000
Message-ID: <15343.patch.97e9f62fbaa7@nixpkgs.nixlore.dev>
In-Reply-To: <15343@nixpkgs.nixlore.dev>
References: <15343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15343/commits/97e9f62fbaa765a62c37f510ff6aea3ed0ecddf8
X-GitHub-Login: thedebugger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index e040af2d3596..21e1eafad630 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -249,7 +249,7 @@ let
     repo = "archiver";
     sha256 = "0b38mrfm3rwgdi7hrp4gjhf0y0f6bw73qjkfrkafxjrdpdg7nyly";
   };
-  
+
   asciinema = buildFromGitHub {
     rev = "v1.2.0";
     owner = "asciinema";
@@ -4177,4 +4177,13 @@ let
 
   };
 
+  gopsutil = buildFromGitHub rec {
+    version = "1.0.0";
+    rev = "37d89088411de59a4ef9fc340afa0e89dfcb4ea9";
+    owner = "shirou";
+    repo = "gopsutil";
+    sha256 = "13bi1d9hw8vr6qjpblryhglm0ikzpijbwhpp6rx7f5yd7sxsswhm";
+    propagatedBuildInputs = [ ];
+  };
+
 }; in self
