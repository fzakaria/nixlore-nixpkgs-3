From: "rohitasva" <rohitasva.rohitasva@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Added pg8000 as dependent python module for data dog postgresql to work
Date: Wed, 12 Aug 2015 17:48:57 +0000
Message-ID: <9222.patch.69b70cbad2de@nixpkgs.nixlore.dev>
In-Reply-To: <9222@nixpkgs.nixlore.dev>
References: <9222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9222/commits/69b70cbad2de07eaaa517b33d44b9755298585fc
X-GitHub-Login: rohitasva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
index cbc5a20997cc..9d28d7c869a4 100644
--- a/pkgs/tools/networking/dd-agent/default.nix
+++ b/pkgs/tools/networking/dd-agent/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
     pythonPackages.pyyaml
     pythonPackages.requests
     pythonPackages.pymongo
+    pythonPackages.pg8000
   ];
   propagatedBuildInputs = [ python tornado ];
 
