From: "Russell O'Connor" <oconnorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cassandra: add procps depencency
Date: Thu, 25 Jun 2015 21:59:47 +0000
Message-ID: <8512.patch.e3501e23f71a@nixpkgs.nixlore.dev>
In-Reply-To: <8512@nixpkgs.nixlore.dev>
References: <8512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8512/commits/e3501e23f71a7b9ec0eab618b0269f8f693bc7ff
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

${cassandra}/conf/cassandra-env.sh calls free program on Linux systems in calculate_heap_sizes().

Adding procps to the path makes the free program available.
---
 pkgs/servers/nosql/cassandra/2.0.nix | 4 +++-
 pkgs/servers/nosql/cassandra/2.1.nix | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/2.0.nix b/pkgs/servers/nosql/cassandra/2.0.nix
index e3ed35241fa3..a4aca1c55c13 100644
--- a/pkgs/servers/nosql/cassandra/2.0.nix
+++ b/pkgs/servers/nosql/cassandra/2.0.nix
@@ -6,6 +6,7 @@
 , gawk
 , bash
 , getopt
+, procps
 }:
 
 let
@@ -34,7 +35,8 @@ stdenv.mkDerivation rec {
         --set JAVA_HOME ${jre} \
         --prefix PATH : ${bash}/bin \
         --prefix PATH : ${getopt}/bin \
-        --prefix PATH : ${gawk}/bin
+        --prefix PATH : ${gawk}/bin \
+        --prefix PATH : ${procps}/bin
     done
 
     wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
diff --git a/pkgs/servers/nosql/cassandra/2.1.nix b/pkgs/servers/nosql/cassandra/2.1.nix
index 2f8cb84117a2..f82daee7b14f 100644
--- a/pkgs/servers/nosql/cassandra/2.1.nix
+++ b/pkgs/servers/nosql/cassandra/2.1.nix
@@ -6,6 +6,7 @@
 , gawk
 , bash
 , getopt
+, procps
 }:
 
 let
@@ -34,7 +35,8 @@ stdenv.mkDerivation rec {
         --set JAVA_HOME ${jre} \
         --prefix PATH : ${bash}/bin \
         --prefix PATH : ${getopt}/bin \
-        --prefix PATH : ${gawk}/bin
+        --prefix PATH : ${gawk}/bin \
+        --prefix PATH : ${procps}/bin
     done
 
     wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
