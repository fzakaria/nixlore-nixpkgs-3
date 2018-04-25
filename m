From: "Andreas Rammhold" <andreas@rammhold.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rabbitmq: 3.6.15 -> 3.7.4
Date: Wed, 25 Apr 2018 05:11:51 +0000
Message-ID: <39466.patch.c01e4a40d768@nixpkgs.nixlore.dev>
In-Reply-To: <39466@nixpkgs.nixlore.dev>
References: <39466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39466/commits/c01e4a40d7680721ee0a2b7e1c4aaccab95f5729
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 3.6 release branch will soon be deprecated / not receive any updates
anymore.

The changelog of the initial 3.7.0 release can be found on GitHub [1].

[1] https://github.com/rabbitmq/rabbitmq-server/releases/tag/v3.7.0
---
 pkgs/servers/amqp/rabbitmq-server/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/amqp/rabbitmq-server/default.nix b/pkgs/servers/amqp/rabbitmq-server/default.nix
index 3d4a8902c918..0c769df0e0d1 100644
--- a/pkgs/servers/amqp/rabbitmq-server/default.nix
+++ b/pkgs/servers/amqp/rabbitmq-server/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, runCommand
-, erlang, python, libxml2, libxslt, xmlto
+, erlang, elixir, python, libxml2, libxslt, xmlto
 , docbook_xml_dtd_45, docbook_xsl, zip, unzip, rsync
 
 , AppKit, Carbon, Cocoa
@@ -13,15 +13,15 @@ let
 
 in stdenv.mkDerivation rec {
   name = "rabbitmq-server-${version}";
-  version = "3.6.15";
+  version = "3.7.4";
 
   src = fetchurl {
-    url = "https://www.rabbitmq.com/releases/rabbitmq-server/v${version}/${name}.tar.xz";
-    sha256 = "1zdmil657mhjmd20jv47s5dfpj2liqwvyg0zv2ky3akanfpgj98y";
+    url = "https://github.com/rabbitmq/rabbitmq-server/releases/download/v${version}/rabbitmq-server-${version}.tar.xz";
+    sha256 = "0y3c3kmj2jnfic4rzfn5x0raigkgscxv94fn3ijnnk535b209iw8";
   };
 
   buildInputs =
-    [ erlang python libxml2 libxslt xmlto docbook_xml_dtd_45 docbook_xsl zip unzip rsync ]
+    [ erlang elixir python libxml2 libxslt xmlto docbook_xml_dtd_45 docbook_xsl zip unzip rsync ]
     ++ stdenv.lib.optionals stdenv.isDarwin [ AppKit Carbon Cocoa ];
 
   outputs = [ "out" "man" "doc" ];
