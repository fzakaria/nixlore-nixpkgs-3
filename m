From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] haskell-OpenGLRaw21: this build was broken by the recent OpenGLRaw update
Date: Sun, 08 Feb 2015 19:21:40 +0000
Message-ID: <6237.patch.0bfd77b0f17c@nixpkgs.nixlore.dev>
In-Reply-To: <6237@nixpkgs.nixlore.dev>
References: <6237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6237/commits/0bfd77b0f17c5b68c5e4576a966065b17d3cf177
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index d298f36467dd..d2bb14335a54 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -446,6 +446,9 @@ self: super: {
   # https://github.com/jimsnow/glome/issues/2
   GlomeVec = super.GlomeVec.override { llvm = pkgs.llvm_34; };
 
+  # Upstream notified by e-mail.
+  OpenGLRaw21 = markBrokenVersion "1.2.0.1" super.OpenGLRaw21;
+
 } // {
 
   # Not on Hackage.
