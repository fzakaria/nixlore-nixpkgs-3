From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lynx: enable default-colors
Date: Sun, 17 Mar 2019 15:43:36 +0000
Message-ID: <57803.patch.3912502cbb5d@nixpkgs.nixlore.dev>
In-Reply-To: <57803@nixpkgs.nixlore.dev>
References: <57803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57803/commits/3912502cbb5d3c430192e13ff0defe849444dbd2
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building with this option allows Lynx to optionally use the default
colors of the terminal, when compiled with ncurses or slang. It does not
(as far as I know) change any default behavior.

Since we build with ncurses, I don't think there's any reason not to
have this.
---
 pkgs/applications/networking/browsers/lynx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
index cb44e79839b0..d6b775107d06 100644
--- a/pkgs/applications/networking/browsers/lynx/default.nix
+++ b/pkgs/applications/networking/browsers/lynx/default.nix
@@ -23,6 +23,7 @@ stdenv.mkDerivation rec {
   hardeningEnable = [ "pie" ];
 
   configureFlags = [
+    "--enable-default-colors"
     "--enable-widec"
     "--enable-ipv6"
   ] ++ stdenv.lib.optional sslSupport "--with-ssl";
