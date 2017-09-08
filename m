From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] srtp: build as shared library
Date: Fri, 08 Sep 2017 16:05:27 +0000
Message-ID: <29124.patch.15fdfa929688@nixpkgs.nixlore.dev>
In-Reply-To: <29124@nixpkgs.nixlore.dev>
References: <29124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29124/commits/15fdfa929688168c41eeccefcf51814cebeeb653
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5a04d38ca62119e4669d829a9f0c0adfd1e77902)
---
 pkgs/development/libraries/srtp/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/srtp/default.nix b/pkgs/development/libraries/srtp/default.nix
index ba213dc98e76..27194aabd1bb 100644
--- a/pkgs/development/libraries/srtp/default.nix
+++ b/pkgs/development/libraries/srtp/default.nix
@@ -23,6 +23,8 @@ stdenv.mkDerivation rec {
     "--disable-debug"
   ] ++ optional (openssl != null) "--enable-openssl";
 
+  buildFlags = [ "shared_library" ];
+
   postInstall = ''
     rm -rf $out/bin
   '';
