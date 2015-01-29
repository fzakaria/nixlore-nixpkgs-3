From: "Edward O'Callaghan" <eocallaghan@alterapraxis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zd1211fw: update from 1.4 to 1.5
Date: Thu, 29 Jan 2015 12:55:30 +0000
Message-ID: <6055.patch.32e9704b61fa@nixpkgs.nixlore.dev>
In-Reply-To: <6055@nixpkgs.nixlore.dev>
References: <6055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6055/commits/32e9704b61fa6d2c69e30963623c2908a24c6949
X-GitHub-Login: victoredwardocallaghan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potentially fixes CVE-2012-2187.

Signed-off-by: Edward O'Callaghan <eocallaghan@alterapraxis.com>
---
 pkgs/os-specific/linux/firmware/zd1211/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/firmware/zd1211/default.nix b/pkgs/os-specific/linux/firmware/zd1211/default.nix
index cb4466dc20f4..96e534e3b805 100644
--- a/pkgs/os-specific/linux/firmware/zd1211/default.nix
+++ b/pkgs/os-specific/linux/firmware/zd1211/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "zd1211-firmware";
-  version = "1.4";
+  version = "1.5";
 
   name = "${pname}-${version}";
   
   src = fetchurl {
     url = "mirror://sourceforge/zd1211/${name}.tar.bz2";
-    sha256 = "866308f6f59f7075f075d4959dff2ede47735c751251fecd1496df1ba4d338e1";
+    sha256 = "04ibs0qw8bh6h6zmm5iz6lddgknwhsjq8ib3gyck6a7psw83h7gi";
   };
   
   buildPhase = "true";
