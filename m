From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vampire: enable parallel building
Date: Thu, 05 Jul 2018 13:57:39 +0000
Message-ID: <43071.patch.7353d8396d33@nixpkgs.nixlore.dev>
In-Reply-To: <43071@nixpkgs.nixlore.dev>
References: <43071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43071/commits/7353d8396d339d5e44759a0d647f0dd77ef055c0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/vampire/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/logic/vampire/default.nix b/pkgs/applications/science/logic/vampire/default.nix
index 4f2154d2112e..e05839b2a143 100644
--- a/pkgs/applications/science/logic/vampire/default.nix
+++ b/pkgs/applications/science/logic/vampire/default.nix
@@ -39,6 +39,8 @@ stdenv.mkDerivation rec {
     })
   ];
 
+  enableParallelBuilding = true;
+
   fixupPhase = ''
     rm -rf z3
   '';
