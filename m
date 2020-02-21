From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] sway: add debug symbols in separate output
Date: Fri, 21 Feb 2020 21:50:01 +0000
Message-ID: <80751.patch.989b916155c3@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751/commits/989b916155c3379a269c4453f814dc1f4e933b6c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index a020c10a3485..d11bbb0b3385 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -22,6 +22,8 @@ stdenv.mkDerivation rec {
     ./load-configuration-from-etc.patch
   ];
 
+  separateDebugInfo = true;
+
   nativeBuildInputs = [
     pkgconfig meson ninja scdoc
   ];
