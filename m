From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] idris2: add chez dependency
Date: Mon, 14 Oct 2019 14:00:15 +0000
Message-ID: <71125.patch.870aea6cffee@nixpkgs.nixlore.dev>
In-Reply-To: <71125@nixpkgs.nixlore.dev>
References: <71125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71125/commits/870aea6cffee56dd4360179af12b2a66a05bdb4d
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/idris-modules/idris2/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/idris-modules/idris2/default.nix b/pkgs/development/idris-modules/idris2/default.nix
index 08abfd51f1c1..c9f4e2a7470f 100644
--- a/pkgs/development/idris-modules/idris2/default.nix
+++ b/pkgs/development/idris-modules/idris2/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , contrib
 , lib
+, chez
 , optimized ? true
 }:
 build-idris-package rec {
@@ -10,6 +11,8 @@ build-idris-package rec {
 
   idrisDeps = [ contrib ];
 
+  extraBuildInputs = [ chez ];
+
   src = fetchFromGitHub {
     owner = "edwinb";
     repo = name;
