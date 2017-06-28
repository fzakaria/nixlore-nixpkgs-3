From: "Corbin" <cds@corbinsimpson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] ndn: Fix wrong outputs.
Date: Wed, 28 Jun 2017 07:17:11 +0000
Message-ID: <26923.patch.9d8c511fa8a5@nixpkgs.nixlore.dev>
In-Reply-To: <26923@nixpkgs.nixlore.dev>
References: <26923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26923/commits/9d8c511fa8a53a694c27f819977e16d5d4e6bdfb
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ndn-cxx/default.nix | 2 ++
 pkgs/servers/named-data/nfd/default.nix        | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ndn-cxx/default.nix b/pkgs/development/libraries/ndn-cxx/default.nix
index de1e5629c35a..e26bd5445cde 100644
--- a/pkgs/development/libraries/ndn-cxx/default.nix
+++ b/pkgs/development/libraries/ndn-cxx/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation {
     LD_LIBRARY_PATH=build/ build/unit-tests
   '';
 
+  outputs = [ "dev" "out" ];
+
   meta = with stdenv.lib; {
     homepage = "http://named-data.net/";
     description = "A Named Data Neworking (NDN) or Content Centric Networking (CCN) abstraction";
diff --git a/pkgs/servers/named-data/nfd/default.nix b/pkgs/servers/named-data/nfd/default.nix
index fb9e73aed003..e7350b5f2b12 100644
--- a/pkgs/servers/named-data/nfd/default.nix
+++ b/pkgs/servers/named-data/nfd/default.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   '';
   # Even though there are binaries, they don't get put in "bin" by default, so
   # this ordering seems to be a better one. ~ C.
-  outputs = [ "out" "dev" "doc" ];
+  outputs = [ "out" "dev" ];
   meta = with stdenv.lib; {
     homepage = "http://named-data.net/";
     description = "Named Data Neworking (NDN) Forwarding Daemon";
