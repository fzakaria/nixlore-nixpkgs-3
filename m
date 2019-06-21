From: "cw" <cw@polycular.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] elixir: remove obosolete glibcLocales
Date: Fri, 21 Jun 2019 09:11:53 +0000
Message-ID: <63606.patch.24a2ee8fac09@nixpkgs.nixlore.dev>
In-Reply-To: <63606@nixpkgs.nixlore.dev>
References: <63606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63606/commits/24a2ee8fac0902fe8119249a77bfc94556954eb0
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As C.UTF-8 is available now.
---
 pkgs/development/interpreters/elixir/generic-builder.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 844d6eeb4fb9..b7e98af21097 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -22,10 +22,8 @@ in
 
     buildInputs = [ erlang rebar makeWrapper ];
 
-    LOCALE_ARCHIVE = stdenv.lib.optionalString stdenv.isLinux
-      "${pkgs.glibcLocales}/lib/locale/locale-archive";
-    LANG = "en_US.UTF-8";
-    LC_TYPE = "en_US.UTF-8";
+    LANG = "C.UTF-8";
+    LC_TYPE = "C.UTF-8";
 
     setupHook = ./setup-hook.sh;
 
