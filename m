From: "Chris Martin" <ch.martin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geth: add top-level package
Date: Wed, 25 May 2016 17:39:27 +0000
Message-ID: <15702.patch.4b5b0a7caa3d@nixpkgs.nixlore.dev>
In-Reply-To: <15702@nixpkgs.nixlore.dev>
References: <15702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15702/commits/4b5b0a7caa3d3cd92b0cfb18bea8be59c8cbd112
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99fb033c7fcb..eb09f0c18f79 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9870,6 +9870,8 @@ in
 
   gatling = callPackage ../servers/http/gatling { };
 
+  geth = goPackages.ethereum.bin // { outputs = [ "bin" ]; };
+
   glabels = callPackage ../applications/graphics/glabels { };
 
   grafana = (callPackage ../servers/monitoring/grafana { }).bin // { outputs = ["bin"]; };
