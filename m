From: "Greg Price" <gnprice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] netmask: enable structured attrs
Date: Sun, 12 Apr 2020 00:44:34 +0000
Message-ID: <85042.patch.5d2fb45e5f50@nixpkgs.nixlore.dev>
In-Reply-To: <85042@nixpkgs.nixlore.dev>
References: <85042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85042/commits/5d2fb45e5f50b8e39f4b10a2dcefe055e9c52126
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First demo example!

Tested in nix-shell that both `netmask` and `info netmask`
seem to work.

Also studied the build log before and after (with the output
hash normalized away), and no difference was visible there.
---
 pkgs/tools/networking/netmask/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/networking/netmask/default.nix b/pkgs/tools/networking/netmask/default.nix
index 864838bdd390..63e87e1d20c8 100644
--- a/pkgs/tools/networking/netmask/default.nix
+++ b/pkgs/tools/networking/netmask/default.nix
@@ -3,6 +3,7 @@
 stdenv.mkDerivation rec {
   pname = "netmask";
   version = "2.4.4";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tlby";
