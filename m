From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] buildRubyGem: allow overrides via overrideRubyGemAttrs
Date: Sat, 09 May 2020 14:54:57 +0000
Message-ID: <87394.patch.326d976a00c3@nixpkgs.nixlore.dev>
In-Reply-To: <87394@nixpkgs.nixlore.dev>
References: <87394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87394/commits/326d976a00c356e8e53cee258d3e10129cd2a472
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index 158d5891ec3a..952e421f3b13 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -22,7 +22,7 @@
 , ruby, bundler
 } @ defs:
 
-lib.makeOverridable (
+lib.makeOverridableWithName "overrideRubyGemAttrs" (
 
 { name ? null
 , gemName
