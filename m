From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] hevm: disable bin output to prevent a cycle
Date: Wed, 13 Dec 2017 10:19:43 +0000
Message-ID: <32629.patch.3410fdd02b45@nixpkgs.nixlore.dev>
In-Reply-To: <32629@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629/commits/3410fdd02b45a686e796512b3460fca8675d9102
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/hevm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/altcoins/hevm.nix b/pkgs/applications/altcoins/hevm.nix
index 1aa598f32545..8fc5bc12a315 100644
--- a/pkgs/applications/altcoins/hevm.nix
+++ b/pkgs/applications/altcoins/hevm.nix
@@ -28,6 +28,8 @@ lib.overrideDerivation (mkDerivation rec {
   isLibrary = false;
   isExecutable = true;
   enableSharedExecutables = false;
+  # TODO: it creates cycle between out and bin
+  enableSeparateBinOutput = false;
 
   postInstall = ''
     wrapProgram $out/bin/hevm \
