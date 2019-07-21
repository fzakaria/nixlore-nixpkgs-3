From: =?utf-8?q?=C5=81ukasz_Niemier?= <lukasz@niemier.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Allow overriding SSL library in Erlang
Date: Sun, 21 Jul 2019 17:49:33 +0000
Message-ID: <65233.patch.8a50534a8d20@nixpkgs.nixlore.dev>
In-Reply-To: <65233@nixpkgs.nixlore.dev>
References: <65233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65233/commits/8a50534a8d20bcc593f1ec48551a5c16d335ca7e
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Erlang uses OpenSSL only as a primitives provider and without ability to
replace library we are cut out of using newer primitives (for example
Ed25519 is not available when built with OpenSSL 1.0.2).
---
 pkgs/development/interpreters/erlang/generic-builder.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 3f1c21cc8819..c4a5ece858df 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -16,6 +16,7 @@
 , enableThreads ? true
 , enableSmpSupport ? true
 , enableKernelPoll ? true
+, ssl ? openssl,
 , javacSupport ? false, javacPackages ? [ openjdk ]
 , odbcSupport ? false, odbcPackages ? [ unixODBC ]
 , wxSupport ? true, wxPackages ? [ libGLU_combined wxGTK xorg.libX11 ]
@@ -50,7 +51,7 @@ in stdenv.mkDerivation ({
 
   nativeBuildInputs = [ autoconf makeWrapper perl gnum4 libxslt libxml2 ];
 
-  buildInputs = [ ncurses openssl ]
+  buildInputs = [ ncurses ssl ]
     ++ optionals wxSupport wxPackages2
     ++ optionals odbcSupport odbcPackages
     ++ optionals javacSupport javacPackages
