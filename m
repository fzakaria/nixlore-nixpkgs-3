From: "DzmitrySudnik" <dimafirst@tut.by>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hadoop: do not trigger cmake hook for maven deps derivation
Date: Sun, 20 Oct 2019 22:16:00 +0000
Message-ID: <71475.patch.3ed3bf50e83d@nixpkgs.nixlore.dev>
In-Reply-To: <71475@nixpkgs.nixlore.dev>
References: <71475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71475/commits/3ed3bf50e83ddbef1d3a90fe5caf7d8541f5543c
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/hadoop/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
index 5fc35e6a0af1..a30fd5392c75 100644
--- a/pkgs/applications/networking/cluster/hadoop/default.nix
+++ b/pkgs/applications/networking/cluster/hadoop/default.nix
@@ -21,7 +21,7 @@ let
         # perform fake build to make a fixed-output derivation of dependencies downloaded from maven central (~100Mb in ~3000 files)
         fetched-maven-deps = stdenv.mkDerivation {
           name = "hadoop-${version}-maven-deps";
-          inherit src postUnpack nativeBuildInputs buildInputs;
+          inherit src postUnpack nativeBuildInputs buildInputs dontConfigure;
           buildPhase = ''
             while mvn package -Dmaven.repo.local=$out/.m2 ${mavenFlags} -Dmaven.wagon.rto=5000; [ $? = 1 ]; do
               echo "timeout, restart maven to continue downloading"
