From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pies: look in /etc for configuration
Date: Tue, 29 Aug 2017 19:18:45 +0000
Message-ID: <28710.patch.012b6bcbc128@nixpkgs.nixlore.dev>
In-Reply-To: <28710@nixpkgs.nixlore.dev>
References: <28710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28710/commits/012b6bcbc1281141fe215b3d87a8395208a4f1b0
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pies/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/pies/default.nix b/pkgs/servers/pies/default.nix
index 2251d44ff386..c472f767d525 100644
--- a/pkgs/servers/pies/default.nix
+++ b/pkgs/servers/pies/default.nix
@@ -8,6 +8,8 @@ stdenv.mkDerivation rec {
     sha256 = "12r7rjjyibjdj08dvwbp0iflfpzl4s0zhn6cr6zj3hwf9gbzgl1g";
   };
 
+  configureFlags = ["--sysconfdir=/etc"];
+
   hardeningDisable = [ "format" ];
 
   doCheck = true;
