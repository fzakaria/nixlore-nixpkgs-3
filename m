From: "Gleb Peregud" <gleber.p@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make rebar3-nix-bootstrap depend on erlang.
Date: Sat, 16 Jan 2016 17:58:54 +0000
Message-ID: <12429.patch.0692c6a96d41@nixpkgs.nixlore.dev>
In-Reply-To: <12429@nixpkgs.nixlore.dev>
References: <12429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12429/commits/0692c6a96d415d9e7cf300b7c19640c2aa1efc9c
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes patchShebangs ability to properly fix up path to escript
binary.
---
 .../development/tools/erlang/rebar3-nix-bootstrap/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/erlang/rebar3-nix-bootstrap/default.nix b/pkgs/development/tools/erlang/rebar3-nix-bootstrap/default.nix
index 347ec1d8bb68..b32d196272b7 100644
--- a/pkgs/development/tools/erlang/rebar3-nix-bootstrap/default.nix
+++ b/pkgs/development/tools/erlang/rebar3-nix-bootstrap/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchFromGitHub }:
+{stdenv, fetchFromGitHub, erlang }:
 
 stdenv.mkDerivation rec {
     name = "rebar3-nix-bootstrap";
@@ -11,6 +11,8 @@ stdenv.mkDerivation rec {
         sha256 = "0xyj7j59dmxyl5nhhsmb0r1pihmk0s4k02ga1rfgm30rij6n7431";
     };
 
+    buildInputs = [ erlang ];
+
     installFlags = "PREFIX=$(out)";
 
     meta = {
