From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute: allow to load ebpf programs
Date: Tue, 07 Aug 2018 09:40:27 +0000
Message-ID: <44598.patch.56c4c7edf899@nixpkgs.nixlore.dev>
In-Reply-To: <44598@nixpkgs.nixlore.dev>
References: <44598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44598/commits/56c4c7edf899cd7aac89dc130f19bd757afaa6ef
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...via passing libelf as a buildinput.
---
 pkgs/os-specific/linux/iproute/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/iproute/default.nix b/pkgs/os-specific/linux/iproute/default.nix
index 4204105bb605..d8197edc46c5 100644
--- a/pkgs/os-specific/linux/iproute/default.nix
+++ b/pkgs/os-specific/linux/iproute/default.nix
@@ -1,4 +1,6 @@
-{ fetchurl, stdenv, config, flex, bash, bison, db, iptables, pkgconfig }:
+{ fetchurl, stdenv, config, flex, bash, bison, db, iptables, pkgconfig
+, libelf
+}:
 
 stdenv.mkDerivation rec {
   name = "iproute2-${version}";
@@ -35,7 +37,7 @@ stdenv.mkDerivation rec {
     "CONFDIR=$(out)/etc/iproute2"
   ];
 
-  buildInputs = [ db iptables ];
+  buildInputs = [ db iptables libelf ];
   nativeBuildInputs = [ bison flex pkgconfig ];
 
   enableParallelBuilding = true;
