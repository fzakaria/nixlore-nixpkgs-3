From: "Nathan Bijnens" <nathan@nathan.gs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Zookeeper: don't log timestamps (journald takes care of that).
Date: Sun, 24 Aug 2014 15:44:47 +0000
Message-ID: <3762.patch.ecb2c97eae2b@nixpkgs.nixlore.dev>
In-Reply-To: <3762@nixpkgs.nixlore.dev>
References: <3762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3762/commits/ecb2c97eae2b9476ca78c3109abed7f6fd9bd4c9
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/zookeeper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/zookeeper.nix b/nixos/modules/services/misc/zookeeper.nix
index e1838b878d21..a7e52cc8575f 100755
--- a/nixos/modules/services/misc/zookeeper.nix
+++ b/nixos/modules/services/misc/zookeeper.nix
@@ -78,7 +78,7 @@ in {
       log4j.rootLogger=INFO, CONSOLE
       log4j.appender.CONSOLE=org.apache.log4j.ConsoleAppender
       log4j.appender.CONSOLE.layout=org.apache.log4j.PatternLayout
-      log4j.appender.CONSOLE.layout.ConversionPattern=%d{ISO8601} [myid:%X{myid}] - %-5p [%t:%C{1}@%L] - %m%n
+      log4j.appender.CONSOLE.layout.ConversionPattern=[myid:%X{myid}] - %-5p [%t:%C{1}@%L] - %m%n
       '';
       type = types.str;
     };
