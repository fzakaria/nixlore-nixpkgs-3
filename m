From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] linuxPackages.vhba: fix compilation with linux-4.14
Date: Fri, 19 Jan 2018 13:43:57 +0000
Message-ID: <34044.patch.a5e1457373bc@nixpkgs.nixlore.dev>
In-Reply-To: <34044@nixpkgs.nixlore.dev>
References: <34044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34044/commits/a5e1457373bc961f7e03b79b50f6774c31d68837
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/cdemu/vhba.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/misc/emulators/cdemu/vhba.nix b/pkgs/misc/emulators/cdemu/vhba.nix
index 49de8030e185..5f44f8a037ef 100644
--- a/pkgs/misc/emulators/cdemu/vhba.nix
+++ b/pkgs/misc/emulators/cdemu/vhba.nix
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
 
   makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" "INSTALL_MOD_PATH=$(out)" ];
 
+  nativeBuildInputs = kernel.moduleBuildDependencies;
+
   hardeningDisable = [ "pic" ];
 
   meta = with stdenv.lib; {
