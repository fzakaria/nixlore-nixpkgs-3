From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] notmuch: disable tests on darwin
Date: Sun, 20 Nov 2016 17:02:34 +0000
Message-ID: <20578.patch.8e537041a0ca@nixpkgs.nixlore.dev>
In-Reply-To: <20578@nixpkgs.nixlore.dev>
References: <20578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20578/commits/8e537041a0ca8d0822ae7ffd8c15f2a2674a552c
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index 738b27b69ae9..83eace00b0a4 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     ++ stdenv.lib.optional stdenv.isDarwin fixDarwinDylibNames
     ++ stdenv.lib.optional (!stdenv.isDarwin) gdb;
 
-  doCheck = true;
+  doCheck = !stdenv.isDarwin;
   checkTarget = "test";
 
   patchPhase = ''
