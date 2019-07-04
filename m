From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/24] Another more robust path in flag
Date: Thu, 04 Jul 2019 22:53:40 +0000
Message-ID: <64319.patch.e68d600ee98f@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319/commits/e68d600ee98fc06538542158d140b6b78e580aa7
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/cling/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
index 44650f442aa8..3d060d11d956 100644
--- a/pkgs/development/interpreters/cling/default.nix
+++ b/pkgs/development/interpreters/cling/default.nix
@@ -73,7 +73,7 @@ let
   flags = [
     "-nostdinc"
     "-nostdinc++"
-    "-I" "${gcc-unwrapped}/include/c++/9.3.0"
+    "-I" "${gcc-unwrapped}/include/c++/${gcc-unwrapped.version}"
     "-I" "${unwrapped}/include"
     "-I" "${glibc.dev}/include"
     "-I" "${gcc-unwrapped}/include/c++/${gcc-unwrapped.version}/$(${gcc-unwrapped}/bin/gcc -dumpmachine)"
