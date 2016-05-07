From: "Tanner Doshier" <git@doshitan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-twilio: disable test suite
Date: Sat, 07 May 2016 16:06:21 +0000
Message-ID: <15291.patch.8883c80a2495@nixpkgs.nixlore.dev>
In-Reply-To: <15291@nixpkgs.nixlore.dev>
References: <15291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15291/commits/8883c80a24956cbcd8e0b857259e947b02d1ea30
X-GitHub-Login: doshitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires some environment variables to be set in order to run against
a Twilio account. Not something we want to do I don't think.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e4f4684fb9d3..471dc363a41d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -43,6 +43,7 @@ self: super: {
   options = dontCheck super.options;
   statistics = dontCheck super.statistics;
   c2hs = if pkgs.stdenv.isDarwin then dontCheck super.c2hs else super.c2hs;
+  twilio = dontCheck super.twilio;
 
   # Use the default version of mysql to build this package (which is actually mariadb).
   mysql = super.mysql.override { mysql = pkgs.mysql.lib; };
