From: "Justin Lovinger" <git@justinlovinger.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/30] seadrive-daemon: add documentation
Date: Mon, 12 Aug 2019 20:14:39 +0000
Message-ID: <66540.patch.c5eaf573641f@nixpkgs.nixlore.dev>
In-Reply-To: <66540@nixpkgs.nixlore.dev>
References: <66540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66540/commits/c5eaf573641f265bb1fff8a76a55301fe32b49ae
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seadrive-daemon/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/seadrive-daemon/default.nix b/pkgs/applications/networking/seadrive-daemon/default.nix
index 411afaa3e96c..da1a3584e36d 100644
--- a/pkgs/applications/networking/seadrive-daemon/default.nix
+++ b/pkgs/applications/networking/seadrive-daemon/default.nix
@@ -11,8 +11,13 @@
 }:
 
 let
+  # seadrive-daemon gives "no version information available" warnings
+  # and runtime errors like
+  # "libcurl failed to GET ... SSL peer certificate or SSH remote key was not OK."
+  # with nixpkgs curl
   deblibcurl = callPackage ./lib/deblibcurl {};
   deblibssl = callPackage ./lib/deblibssl {};
+  # seadrive-daemon specifically looks for libevent-2.0 and fails with libevent-2.1
   libevent_2_0 = callPackage ./lib/libevent_2_0 {};
 in stdenv.mkDerivation rec {
   version = "1.0.6";
