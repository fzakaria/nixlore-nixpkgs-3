From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] torch: don't use default value for src
Date: Mon, 14 Mar 2016 10:15:47 +0000
Message-ID: <13913.patch.f499f61c8524@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913/commits/f499f61c85245d28adcd6393b3b2e2a5e891fffc
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/torch/torch-distro.nix            | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/torch/torch-distro.nix b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
index 66e7b15a568c..cbbaf0383c72 100644
--- a/pkgs/applications/science/machine-learning/torch/torch-distro.nix
+++ b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
@@ -1,8 +1,7 @@
 { luarocks, lib , stdenv,  writeText , readline,  makeWrapper,
   less, ncurses, cmake, openblas, coreutils, fetchgit, libuuid, czmq, openssl,
   gnuplot, fetchurl,
-
-  src ? ./.
+  src
 } :
 
 let
