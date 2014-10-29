From: "stewart" <stewart@chaatz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] added git revision to nix hammer pkg to prevent nix build breaks on hammer update
Date: Wed, 29 Oct 2014 03:05:14 +0000
Message-ID: <4714.patch.c98ecd1e5f34@nixpkgs.nixlore.dev>
In-Reply-To: <4714@nixpkgs.nixlore.dev>
References: <4714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4714/commits/c98ecd1e5f3468eb5b34573e447d88d43a0006e3
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/hammer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/parsing/hammer/default.nix b/pkgs/development/tools/parsing/hammer/default.nix
index 99d0c51f7ffb..05cdc8c8319e 100644
--- a/pkgs/development/tools/parsing/hammer/default.nix
+++ b/pkgs/development/tools/parsing/hammer/default.nix
@@ -9,6 +9,7 @@ version = "1.0.0-rc3";
 src = fetchgit {
     url = "git://github.com/UpstandingHackers/hammer";
     sha256 = "1v8f2a6bgjgdkhbqz751bqjlwb9lmqn5x63xcskwcl2b9n36vqi9";
+    rev = "e7aa73446e23f4af2fce5f88572aae848f212c16";
 };
 
 buildInputs = [ glib pkgconfig python scons ];
