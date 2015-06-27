From: "dnhgff" <dnhgff@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell lens: don't run doctests
Date: Sat, 27 Jun 2015 04:41:29 +0000
Message-ID: <8523.patch.099ee1f580b8@nixpkgs.nixlore.dev>
In-Reply-To: <8523@nixpkgs.nixlore.dev>
References: <8523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8523/commits/099ee1f580b847c6be874b58a1569a967ad47ce0
X-GitHub-Login: itcowed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4954e5b01c9e..d732953975d8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -22,6 +22,9 @@ self: super: {
   statistics = dontCheck super.statistics;
   text = dontCheck super.text;
 
+  # Lens doctests take ages to run and ad little value.
+  lens = appendConfigureFlag super.lens [ "-f-test-doctests" ];
+
   # The package doesn't compile with ruby 1.9, which is our default at the moment.
   hruby = super.hruby.override { ruby = pkgs.ruby_2_1; };
 
