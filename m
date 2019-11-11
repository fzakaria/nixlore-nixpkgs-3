From: "jacereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yabai: fix repo field
Date: Mon, 11 Nov 2019 22:57:44 +0000
Message-ID: <73260.patch.cdd99df55c80@nixpkgs.nixlore.dev>
In-Reply-To: <73260@nixpkgs.nixlore.dev>
References: <73260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73260/commits/cdd99df55c809498c072e842dabe8c4dfc5c5fbb
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Ryan Mulligan <ryan@ryantm.com>
---
 pkgs/os-specific/darwin/yabai/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index c30b8b33c6b2..9662821f13d1 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
   version = "2.1.2";
   src = fetchFromGitHub {
     owner = "koekeishiya";
-    repo = "yabai";
+    repo = pname;
     rev = "v${version}";
     sha256 = "0bfag249kk5k25imwxassz0wp6682gjzkhr38dibbrrqvdwig3pg";
   };
