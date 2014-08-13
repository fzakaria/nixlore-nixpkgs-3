From: "Gergely Risko" <errge@nilcons.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Get rid of bootstrap-tools dependency from xz (and therefore stdenv)
Date: Wed, 13 Aug 2014 22:21:20 +0000
Message-ID: <3574.patch.7975fa8528c3@nixpkgs.nixlore.dev>
In-Reply-To: <3574@nixpkgs.nixlore.dev>
References: <3574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3574/commits/7975fa8528c34b0027ccfcfff593755cf62441e4
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0769fc5b77eb76c6a794187f173c48f912fc837c broke this by setting CONFIG_SHELL.
---
 pkgs/tools/compression/xz/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/compression/xz/default.nix b/pkgs/tools/compression/xz/default.nix
index b644f46dff86..e1d7c26fa430 100644
--- a/pkgs/tools/compression/xz/default.nix
+++ b/pkgs/tools/compression/xz/default.nix
@@ -10,6 +10,9 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
 
+  # In stdenv-linux, prevent a dependency on bootstrap-tools.
+  preHook = "unset CONFIG_SHELL";
+
   meta = {
     homepage = http://tukaani.org/xz/;
     description = "XZ, general-purpose data compression software, successor of LZMA";
