From: "Manuel Mendez" <mmendez534@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] netperf: fix build
Date: Wed, 09 May 2018 04:39:19 +0000
Message-ID: <40202.patch.b2acd36b671c@nixpkgs.nixlore.dev>
In-Reply-To: <40202@nixpkgs.nixlore.dev>
References: <40202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40202/commits/b2acd36b671ce171fb3d29173a39234b359ce100
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/netperf/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/netperf/default.nix b/pkgs/applications/networking/netperf/default.nix
index fe58b1d3e28a..153bfc989720 100644
--- a/pkgs/applications/networking/netperf/default.nix
+++ b/pkgs/applications/networking/netperf/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchFromGitHub }:
+{ glibc, libsmbios, stdenv, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   name = "netperf-2.7.0";
@@ -10,6 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "034indn3hicwbvyzgw9f32bv2i7c5iv8b4a11imyn03pw97jzh10";
   };
 
+  buildInputs = [ glibc libsmbios ];
   meta = {
     description = "Benchmark to measure the performance of many different types of networking";
     homepage = http://www.netperf.org/netperf/;
