From: "Tino Breddin" <tino@daogames.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix double slash in mix binary path
Date: Sat, 27 Sep 2014 20:04:56 +0000
Message-ID: <4298.patch.4ef109931048@nixpkgs.nixlore.dev>
In-Reply-To: <4298@nixpkgs.nixlore.dev>
References: <4298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4298/commits/4ef1099310484e15cf90ec7e74eaa45fec933cdf
X-GitHub-Login: tolbrino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/elixir/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index a6fc139e2e5f..9a5d2417df7b 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
     substituteInPlace Makefile \
       --replace "/usr/local" $out
-    substituteInPlace bin//mix \
+    substituteInPlace bin/mix \
       --replace "/usr/bin/env elixir" "$out/bin/elixir"
   '';
 
