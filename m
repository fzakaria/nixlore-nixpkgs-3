From: "Brian McKenna" <brian@simpleenergy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable experimental for gst-plugins-good-1.4.5
Date: Wed, 21 Jan 2015 02:31:34 +0000
Message-ID: <5879.patch.2e490b282fb0@nixpkgs.nixlore.dev>
In-Reply-To: <5879@nixpkgs.nixlore.dev>
References: <5879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5879/commits/2e490b282fb0c5d0f7271f5e4ee660f0623ad76e
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gstreamer/good/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index a06747ddc90c..5b234c4626d5 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     sha256 = "0hg6qzdpib9nwn3hdxv0d4rvivi1c4bmxsq2a9hqmamwyzrvbcbr";
   };
 
+  configureFlags = "--enable-experimental";
+
   nativeBuildInputs = [ pkgconfig python ];
 
   buildInputs = [
