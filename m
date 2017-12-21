From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] release.nix: Add gnuplot test to unstable
Date: Thu, 21 Dec 2017 23:45:36 +0000
Message-ID: <32957.patch.85d8de74e8a9@nixpkgs.nixlore.dev>
In-Reply-To: <32957@nixpkgs.nixlore.dev>
References: <32957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32957/commits/85d8de74e8a9c39b559d03a775cf1092b3f7cd5c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release.nix b/pkgs/top-level/release.nix
index 201c3a38cf8b..04fd335b3b50 100644
--- a/pkgs/top-level/release.nix
+++ b/pkgs/top-level/release.nix
@@ -117,6 +117,7 @@ let
               jobs.tests.stdenv-inputs.x86_64-linux
               jobs.tests.stdenv-inputs.x86_64-darwin
               jobs.tests.macOSSierraShared.x86_64-darwin
+              jobs.tests.gnuplot.x86_64-linux
             ] ++ lib.collect lib.isDerivation jobs.stdenvBootstrapTools;
         };
 
