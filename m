From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chit: upgrade cargo fetcher and cargoSha256
Date: Sun, 16 Feb 2020 08:56:11 +0000
Message-ID: <80258.patch.7918b7baf398@nixpkgs.nixlore.dev>
In-Reply-To: <80258@nixpkgs.nixlore.dev>
References: <80258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80258/commits/7918b7baf398fadc2ff2e24f03bc296710f21954
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Infra upgrade as part of #79975; no functional change expected.
---
 pkgs/development/tools/chit/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/tools/chit/default.nix b/pkgs/development/tools/chit/default.nix
index 965f12002354..9859739a1dfd 100644
--- a/pkgs/development/tools/chit/default.nix
+++ b/pkgs/development/tools/chit/default.nix
@@ -15,10 +15,7 @@ buildRustPackage rec {
     sha256 = "0iixczy3cad44j2d7zzj8f3lnmp4jwnb0snmwfgiq3vj9wrn28pz";
   };
 
-  # Delete this on next update; see #79975 for details
-  legacyCargoFetcher = true;
-
-  cargoSha256 = "0k6z69a09ps55w2rdgnf92yscw6rlbcpb4q9yf3rsav15pgpqvw8";
+  cargoSha256 = "1w25k3bqmmcrhpkw510vbwph0rfmrzi2wby0z2rz1q4k1f9k486m";
 
   nativeBuildInputs = stdenv.lib.optionals stdenv.isLinux [ pkgconfig ];
   buildInputs = []
