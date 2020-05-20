From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxc: backport cpuset initialisation fix
Date: Wed, 20 May 2020 14:37:03 +0000
Message-ID: <88437.patch.7a556b33935b@nixpkgs.nixlore.dev>
In-Reply-To: <88437@nixpkgs.nixlore.dev>
References: <88437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88437/commits/7a556b33935b2073ac23c24609a50f4a46b2aa7f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #88430
---
 pkgs/os-specific/linux/lxc/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
index fff66fe328a5..15573a08e690 100644
--- a/pkgs/os-specific/linux/lxc/default.nix
+++ b/pkgs/os-specific/linux/lxc/default.nix
@@ -26,6 +26,10 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./support-db2x.patch
+    (fetchurl {
+      url = https://github.com/lxc/lxc/commit/b31d62b847a3ee013613795094cce4acc12345ef.patch;
+      sha256 = "0j4ch22l81b20m03l818442ra47hw4k6zyizsn3a0q3gv6mq5h7x";
+    })
   ];
 
   postPatch = ''
