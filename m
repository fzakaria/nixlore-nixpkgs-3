From: "Meyer S. Jacobs" <meyermagic@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libcommuni: enabled doCheck
Date: Thu, 30 Jun 2016 01:47:47 +0000
Message-ID: <16612.patch.2952d9788cff@nixpkgs.nixlore.dev>
In-Reply-To: <16612@nixpkgs.nixlore.dev>
References: <16612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16612/commits/2952d9788cffccc28da10cff2388a4a37e2a8d7c
X-GitHub-Login: Meyermagic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcommuni/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/libcommuni/default.nix b/pkgs/development/libraries/libcommuni/default.nix
index f4cc5f00975a..77d8ad8da895 100644
--- a/pkgs/development/libraries/libcommuni/default.nix
+++ b/pkgs/development/libraries/libcommuni/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
     sed -i -e 's|/bin/pwd|pwd|g' configure
   '';
 
+  doCheck = true;
+
   meta = with stdenv.lib; {
     description = "A cross-platform IRC framework written with Qt";
     homepage = https://communi.github.io;
