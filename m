From: "Paulus Esterhazy" <pesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: Fix for Darwin
Date: Wed, 19 Aug 2015 18:58:05 +0000
Message-ID: <9346.patch.f683031df223@nixpkgs.nixlore.dev>
In-Reply-To: <9346@nixpkgs.nixlore.dev>
References: <9346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9346/commits/f683031df22332e372ec8bae5883a21b416ba073
X-GitHub-Login: pesterhazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pass/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index 0480962fb966..3315683967cc 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -3,7 +3,7 @@
 , makeWrapper
 
 , xclip ? null, xdotool ? null, dmenu ? null
-, x11Support ? true
+, x11Support ? !stdenv.isDarwin
 }:
 
 assert x11Support -> xclip != null
