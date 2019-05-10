From: "Bas van Dijk" <v.dijk.bas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] journalbeat7: fix binary by setting RPATH to systemd using patchelf
Date: Fri, 10 May 2019 16:55:43 +0000
Message-ID: <61244.patch.25c0ce11c8aa@nixpkgs.nixlore.dev>
In-Reply-To: <61244@nixpkgs.nixlore.dev>
References: <61244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61244/commits/25c0ce11c8aadaf2ddca8c9baa7adae378fa8fa4
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 42c9c6df73a1813fd485a5ec731b621ed8371989)
---
 pkgs/misc/logging/beats/7.x.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index 629f4128acb7..12e08dfeec69 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -45,5 +45,8 @@ in {
       journal entries from Linuxes with systemd.
     '';
     buildInputs = [ systemd.dev ];
+    postFixup = let libPath = stdenv.lib.makeLibraryPath [ systemd.lib ]; in ''
+      patchelf --set-rpath ${libPath} "$bin/bin/journalbeat"
+    '';
   };
 }
