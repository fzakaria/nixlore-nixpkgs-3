From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin: fixed elixir (mix binary)
Date: Mon, 04 Jul 2016 20:39:48 +0000
Message-ID: <16712.patch.b20d264fcb5c@nixpkgs.nixlore.dev>
In-Reply-To: <16712@nixpkgs.nixlore.dev>
References: <16712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16712/commits/b20d264fcb5c9f82e26f35b125dc4acd1f281ed4
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- coreutils bin/env seems to be broken on darwin at the moment
---
 pkgs/development/interpreters/elixir/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/elixir/default.nix b/pkgs/development/interpreters/elixir/default.nix
index fe78b9660807..6ab9ee5b84e2 100644
--- a/pkgs/development/interpreters/elixir/default.nix
+++ b/pkgs/development/interpreters/elixir/default.nix
@@ -48,8 +48,9 @@ stdenv.mkDerivation rec {
         --set CURL_CA_BUNDLE /etc/ssl/certs/ca-certificates.crt
     done
 
+  '' + stdenv.lib.optionalString (!stdenv.isDarwin) ''
     substituteInPlace $out/bin/mix \
-          --replace "/usr/bin/env elixir" "${coreutils}/bin/env elixir"
+      --replace "/usr/bin/env elixir" "${coreutils}/bin/env elixir"
   '';
 
   meta = with stdenv.lib; {
