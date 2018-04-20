From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fetchCrate: Add extraPostFetch argument
Date: Fri, 20 Apr 2018 22:23:39 +0000
Message-ID: <39287.patch.f464fe258b9d@nixpkgs.nixlore.dev>
In-Reply-To: <39287@nixpkgs.nixlore.dev>
References: <39287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39287/commits/f464fe258b9d224c58db1941424714bb393ad236
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetchcrate.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
index 95dfd38b12ae..6f3ca6b2a392 100644
--- a/pkgs/build-support/rust/fetchcrate.nix
+++ b/pkgs/build-support/rust/fetchcrate.nix
@@ -3,6 +3,7 @@
 { crateName
 , version
 , sha256
+, extraPostFetch ? ""
 , ... } @ args:
 
 lib.overrideDerivation (fetchurl ({
@@ -29,7 +30,9 @@ lib.overrideDerivation (fetchurl ({
         mkdir $out
       fi
       mv "$unpackDir/$fn" "$out"
+
+      ${extraPostFetch}
     '';
-} // removeAttrs args [ "crateName" "version" ]))
+} // removeAttrs args [ "crateName" "version" "extraPostFetch" ]))
 # Hackety-hack: we actually need unzip hooks, too
 (x: {nativeBuildInputs = x.nativeBuildInputs++ [unzip];})
