From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leancrypto: disable performance test suite
Date: Thu, 31 Dec 2026 17:37:20 +0000
Message-ID: <609908.patch.65a9d4664f1b@nixpkgs.nixlore.dev>
In-Reply-To: <609908@nixpkgs.nixlore.dev>
References: <609908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609908/commits/65a9d4664f1b8392cf861f848cc6e02a44bb2a02
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the performance test suite in leancrypto is *painfully* slow to run.
this is because it has many many expensive tests and it disables
parallelism for these tests, presumably so that multiple jobs dont fight
over cpu. however, we

a) have higher parallelism from nix builds running in the background, so
   this is a bit silly, and
b) really dont want to take the several hours it takes to run this suite
   locally.

we can get 90% of the benefit with a build time in the minutes instead
of hours if we skip the performance test suite and only run the
regression suite. that should still find most issues with the nix
packaging and actually makes this package not-hell to build locally.
---
 pkgs/by-name/le/leancrypto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/leancrypto/package.nix b/pkgs/by-name/le/leancrypto/package.nix
index e68fc7a05cde..539ffaf8e74f 100644
--- a/pkgs/by-name/le/leancrypto/package.nix
+++ b/pkgs/by-name/le/leancrypto/package.nix
@@ -79,6 +79,7 @@ stdenv.mkDerivation rec {
   ];
 
   doCheck = true;
+  mesonCheckFlags = [ "--no-suite=performance" ];
 
   __structuredAttrs = true;
 
