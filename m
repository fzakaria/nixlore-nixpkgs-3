From: "Vo Anh Duy" <vo@anhduy.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfdyndns: fix broken build
Date: Wed, 18 Dec 2019 11:48:12 +0000
Message-ID: <75865.patch.0b15fc6e99c1@nixpkgs.nixlore.dev>
In-Reply-To: <75865@nixpkgs.nixlore.dev>
References: <75865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75865/commits/0b15fc6e99c1fa427dce4b979d4a0449987712c5
X-GitHub-Login: voanhduy1512
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/cfdyndns.nix              |  2 +-
 .../networking/dyndns/cfdyndns/default.nix            | 11 +++++------
 2 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/cfdyndns.nix b/nixos/modules/services/misc/cfdyndns.nix
index dcf416022734..33a061a3b3fb 100644
--- a/nixos/modules/services/misc/cfdyndns.nix
+++ b/nixos/modules/services/misc/cfdyndns.nix
@@ -40,7 +40,7 @@ in
       description = "CloudFlare Dynamic DNS Client";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      startAt = "5 minutes";
+      startAt = "*:0/5";
       serviceConfig = {
         Type = "simple";
         User = config.ids.uids.cfdyndns;
diff --git a/pkgs/applications/networking/dyndns/cfdyndns/default.nix b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
index 640421bef8f5..e8ca85843ea5 100644
--- a/pkgs/applications/networking/dyndns/cfdyndns/default.nix
+++ b/pkgs/applications/networking/dyndns/cfdyndns/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper, openssl }:
+{ stdenv, fetchFromGitHub, rustPlatform, makeWrapper, openssl, pkg-config }:
 
 with rustPlatform;
 
@@ -8,13 +8,13 @@ buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "colemickens";
     repo = "cfdyndns";
-    rev = "v${version}";
-    sha256 = "1mcdjykrgh0jq6k6y664lai8sbgzk6j7k0r944f43vg63d1jql5b";
+    rev = "93221d18c42b6cdc766fa43c88bf11dbfc585d9d";
+    sha256 = "1q6mm586vn2928fb567yi09d0iclw2b51xh2kdzawzi2qpgc2vhs";
   };
 
-  cargoSha256 = "1d7jpffkw2m2v37bfdqsl9sqwsl19cgglpa00lwy4ih09kzbc2n9";
+  cargoSha256 = "0xa8w792rsyj1pb6i1rxsn2b1wk4bdm0kmbfhq7yzndfngbrapss";
 
-  buildInputs = [ makeWrapper openssl ];
+  buildInputs = [ makeWrapper openssl pkg-config];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -27,6 +27,5 @@ buildRustPackage rec {
     license = stdenv.lib.licenses.mit;
     maintainers = with maintainers; [ colemickens ];
     platforms = with platforms; linux;
-    broken = true;
   };
 }
