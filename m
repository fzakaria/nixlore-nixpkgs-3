From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] wdisplays: add debug symbols in separate output
Date: Fri, 21 Feb 2020 21:50:00 +0000
Message-ID: <80751.patch.5646f2d2230c@nixpkgs.nixlore.dev>
In-Reply-To: <80751@nixpkgs.nixlore.dev>
References: <80751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80751/commits/5646f2d2230cc038fd10c0f2002c8697c328555f
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/wdisplays/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/graphics/wdisplays/default.nix b/pkgs/tools/graphics/wdisplays/default.nix
index baa05be821bc..cf9060f9b041 100644
--- a/pkgs/tools/graphics/wdisplays/default.nix
+++ b/pkgs/tools/graphics/wdisplays/default.nix
@@ -7,6 +7,8 @@ stdenv.mkDerivation {
 
   buildInputs = [ gtk3 epoxy wayland ];
 
+  separateDebugInfo = true;
+
   src = fetchFromGitHub {
     owner = "cyclopsian";
     repo = "wdisplays";
