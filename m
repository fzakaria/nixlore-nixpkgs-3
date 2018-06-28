From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add a note about placeholder expressions
Date: Thu, 28 Jun 2018 21:08:43 +0000
Message-ID: <42743.patch.228031b8553d@nixpkgs.nixlore.dev>
In-Reply-To: <42743@nixpkgs.nixlore.dev>
References: <42743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42743/commits/228031b8553de0cc25ba37a78613b6a9d1488149
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/thunderbolt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/thunderbolt/default.nix b/pkgs/os-specific/linux/thunderbolt/default.nix
index e6da8233f8da..9d919aaaa938 100644
--- a/pkgs/os-specific/linux/thunderbolt/default.nix
+++ b/pkgs/os-specific/linux/thunderbolt/default.nix
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
   # These can't go in the normal nix cmakeFlags because $out needs to be
   # expanded by the shell, not by cmake or nix.  $ENV{out} doesn't work right
   # either; it results in /build/source/build//nix/store/blahblahblahblah/bin/
+  # TODO: use ${placeholder "out"} when possible.
+  #       See https://github.com/NixOS/nixpkgs/pull/37693
   preConfigure = ''
     cmakeFlags+=" -DUDEV_BIN_DIR=$out/bin"
     cmakeFlags+=" -DUDEV_RULES_DIR=$out/etc/udev/rules.d"
