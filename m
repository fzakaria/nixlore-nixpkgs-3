From: =?utf-8?q?J=C3=A9r=C3=A9mie_Lesage?= <jeremie.lesage@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update nodejs to 8.12.0, fix npm audit bug
Date: Mon, 12 Nov 2018 09:57:55 +0000
Message-ID: <50262.patch.472e7069800e@nixpkgs.nixlore.dev>
In-Reply-To: <50262@nixpkgs.nixlore.dev>
References: <50262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50262/commits/472e7069800eb5ef7e6b8282f6c473536ec4e3bf
X-GitHub-Login: jeremie-lesage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/rambox/fetchNodeModules.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix b/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix
index 047890a932ca..baf73a45a848 100644
--- a/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix
+++ b/pkgs/applications/networking/instant-messengers/rambox/fetchNodeModules.nix
@@ -2,7 +2,7 @@
 
 # Only npm >= 5.4.2 is deterministic, see:
 # https://github.com/npm/npm/issues/17979#issuecomment-332701215
-assert stdenv.lib.versionAtLeast nodejs.version "8.9.0";
+assert stdenv.lib.versionAtLeast nodejs.version "8.12.0";
 
 stdenv.mkDerivation {
   name = "node_modules";
