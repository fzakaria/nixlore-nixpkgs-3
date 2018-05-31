From: "Colin King" <colin@mercury.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kafka: include Kafka Connect shell scripts
Date: Thu, 31 May 2018 18:00:24 +0000
Message-ID: <41322.patch.522693874ce0@nixpkgs.nixlore.dev>
In-Reply-To: <41322@nixpkgs.nixlore.dev>
References: <41322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41322/commits/522693874ce0bef17f5426104ba74ac74c5820ff
X-GitHub-Login: hakujin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Kafka Connect is a newer addition to Kafka and these scripts may be
handy to keep around.
---
 pkgs/servers/apache-kafka/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/apache-kafka/default.nix b/pkgs/servers/apache-kafka/default.nix
index fe67bdd0282c..fd9c48f3469e 100644
--- a/pkgs/servers/apache-kafka/default.nix
+++ b/pkgs/servers/apache-kafka/default.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation rec {
 
     mkdir -p $out/bin
     cp bin/kafka* $out/bin
+    cp bin/connect* $out/bin
 
     # allow us the specify logging directory using env
     substituteInPlace $out/bin/kafka-run-class.sh \
