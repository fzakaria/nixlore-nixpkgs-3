From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: kafka test: fix building for other arches
Date: Tue, 07 Apr 2020 18:45:55 +0000
Message-ID: <84648.patch.6be1626da54d@nixpkgs.nixlore.dev>
In-Reply-To: <84648@nixpkgs.nixlore.dev>
References: <84648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84648/commits/6be1626da54d9ee3748491e59d957965a8b19caf
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b7e843dabf0b2857d6397296158f15da8b8112d)
---
 nixos/tests/kafka.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/kafka.nix b/nixos/tests/kafka.nix
index f3de24e873bb..d29c802b47b4 100644
--- a/nixos/tests/kafka.nix
+++ b/nixos/tests/kafka.nix
@@ -77,7 +77,7 @@ let
           + "--from-beginning --max-messages 1"
       )
     '');
-  }) {});
+  }) { inherit system; });
 
 in with pkgs; {
   kafka_0_9  = makeKafkaTest "kafka_0_9"  apacheKafka_0_9;
