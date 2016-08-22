From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] libaudit: Split into multiple outputs
Date: Mon, 22 Aug 2016 17:30:49 +0000
Message-ID: <17916.patch.27bd2bc56b3a@nixpkgs.nixlore.dev>
In-Reply-To: <17916@nixpkgs.nixlore.dev>
References: <17916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17916/commits/27bd2bc56b3ab956d145be337c5c3f98512351f1
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/audit/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
index de56a8b84160..4b9137decc42 100644
--- a/pkgs/os-specific/linux/audit/default.nix
+++ b/pkgs/os-specific/linux/audit/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "0jwrww1vn7yqxmb84n6y4p58z34gga0ic4rs2msvpzc2x1hxrn31";
   };
 
+  outputs = [ "dev" "out" "bin" "man" ];
+
   buildInputs = [ openldap ]
             ++ stdenv.lib.optional enablePython python;
 
