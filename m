From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yices: fix install target by using 'true' as ldconfig
Date: Wed, 26 Oct 2016 18:04:26 +0000
Message-ID: <19902.patch.8584ec97edc2@nixpkgs.nixlore.dev>
In-Reply-To: <19902@nixpkgs.nixlore.dev>
References: <19902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19902/commits/8584ec97edc281b69d82d86e030d3e669103f824
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/yices/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/yices/default.nix b/pkgs/applications/science/logic/yices/default.nix
index d892a9abb2e2..a34b995eceaa 100644
--- a/pkgs/applications/science/logic/yices/default.nix
+++ b/pkgs/applications/science/logic/yices/default.nix
@@ -15,6 +15,8 @@ stdenv.mkDerivation rec {
                    ];
   buildInputs = [ gmp-static gperf autoreconfHook ];
 
+  installPhase = ''make install LDCONFIG=true'';
+
   meta = {
     description = "A high-performance theorem prover and SMT solver";
     homepage    = "http://yices.csl.sri.com";
