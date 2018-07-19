From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage: use fix' to allow deep overriding of `pkgs` from within Nixpkgs
Date: Thu, 19 Jul 2018 20:47:34 +0000
Message-ID: <43828.patch.d898fe331750@nixpkgs.nixlore.dev>
In-Reply-To: <43828@nixpkgs.nixlore.dev>
References: <43828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43828/commits/d898fe33175005110e45c21146f207f96d3926ae
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/stage.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 5b802aea0758..df929797f40a 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -177,4 +177,6 @@ let
 
 in
   # Return the complete set of packages.
-  lib.fix toFix
+  # Note we use fix' instead of fix in order to perform an override
+  # of the package set from within.
+  lib.fix' toFix
