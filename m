From: "Sebastian Jordan" <sebastian.jordan.mail@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/58] Disable sdl2-ttf tests in haskellng packages.
Date: Sat, 18 Apr 2015 20:33:18 +0000
Message-ID: <7451.patch.0f027cf7fe17@nixpkgs.nixlore.dev>
In-Reply-To: <7451@nixpkgs.nixlore.dev>
References: <7451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7451/commits/0f027cf7fe178e49887ac776a1d08f12e02a09cc
X-GitHub-Login: Balletie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The testsuite of the sdl2-ttf requires user input to finish, thats why
it should be disabled until a version which fixed this problem is
available on hackage.

Closes https://github.com/NixOS/nixpkgs/pull/7464.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index cb908dbb9627..cc875b7d33c9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -426,6 +426,7 @@ self: super: {
   Rlang-QQ = dontCheck super.Rlang-QQ;
   sai-shape-syb = dontCheck super.sai-shape-syb;
   scp-streams = dontCheck super.scp-streams;
+  sdl2-ttf = dontCheck super.sdl2-ttf; # as of version 0.2.1, the test suite requires user intervention
   separated = dontCheck super.separated;
   shadowsocks = dontCheck super.shadowsocks;
   shake-language-c = dontCheck super.shake-language-c;
