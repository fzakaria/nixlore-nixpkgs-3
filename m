From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos-shell:added meta field
Date: Mon, 11 Nov 2019 01:19:54 +0000
Message-ID: <73192.patch.1670d0c7b5a5@nixpkgs.nixlore.dev>
In-Reply-To: <73192@nixpkgs.nixlore.dev>
References: <73192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73192/commits/1670d0c7b5a59d245ec793b38f30ff0d088bacfa
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nixos-shell/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/package-management/nixos-shell/default.nix b/pkgs/tools/package-management/nixos-shell/default.nix
index 4ddc282b0d09..d6763251a3d1 100644
--- a/pkgs/tools/package-management/nixos-shell/default.nix
+++ b/pkgs/tools/package-management/nixos-shell/default.nix
@@ -17,4 +17,10 @@ stdenv.mkDerivation rec{
     mkdir -p $out/bin
     GOPATH=$src HOME="." go build -o $out/bin/nixos-shell nixos-shell
     '';
+  meta = with stdenv.lib;{
+    homepage = https://github.com/wavewave/nixos-shell ;
+    description = "Spawn ephemeral development environments in containers,like nix-shell only more";
+    license = licenses.free;
+    platform = platforms.linux;
+  };
 }
