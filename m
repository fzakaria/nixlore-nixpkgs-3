From: "Jakob Gillich" <jakob@gillich.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish: fix merge conflict
Date: Tue, 05 Jan 2016 22:36:17 +0000
Message-ID: <12167.patch.5e5ecb7b6f47@nixpkgs.nixlore.dev>
In-Reply-To: <12167@nixpkgs.nixlore.dev>
References: <12167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12167/commits/5e5ecb7b6f476af51dcad4ac05b556a3860cad6f
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patches got duplicated
---
 pkgs/shells/fish/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
index 0fa8e82fb890..1419b180d728 100644
--- a/pkgs/shells/fish/default.nix
+++ b/pkgs/shells/fish/default.nix
@@ -5,16 +5,13 @@ stdenv.mkDerivation rec {
   name = "fish-${version}";
   version = "2.2.0";
 
-  patches = [ ./command-not-found.patch ];
+  patches = [ ./etc_config.patch ./builtin_status.patch ./command-not-found.patch ];
 
   src = fetchurl {
     url = "http://fishshell.com/files/${version}/${name}.tar.gz";
     sha256 = "0ympqz7llmf0hafxwglykplw6j5cz82yhlrw50lw4bnf2kykjqx7";
   };
 
-  # builtin_status has been upstreamed https://github.com/fish-shell/fish-shell/pull/2636
-  patches = [ ./etc_config.patch ./builtin_status.patch ];
-
   buildInputs = [ ncurses libiconv ];
 
   # Required binaries during execution
