From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjdk10: build Shenandoah fork
Date: Sat, 24 Mar 2018 02:55:02 +0000
Message-ID: <37722.patch.b6cf384f2874@nixpkgs.nixlore.dev>
In-Reply-To: <37722@nixpkgs.nixlore.dev>
References: <37722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37722/commits/b6cf384f287458331ff8d6730a2c805fce41e4ab
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 pkgs/development/compilers/openjdk/10.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/10.nix b/pkgs/development/compilers/openjdk/10.nix
index 545a333029d7..73359f854f31 100644
--- a/pkgs/development/compilers/openjdk/10.nix
+++ b/pkgs/development/compilers/openjdk/10.nix
@@ -26,8 +26,9 @@ let
     name = "openjdk-${update}-b${build}";
 
     src = fetchurl {
-      url = "http://hg.openjdk.java.net/jdk-updates/jdk10u/archive/${repover}.tar.gz";
-      sha256 = "1a2cjad816qilsigkq035rqzfhzmq5vaz1klilrrws456flbsjlg";
+      # NOTE: this is Shenandoah at jdk-10+46 with backported patches
+      url = "http://hg.openjdk.java.net/shenandoah/jdk10/archive/f45781c7e1da.tar.gz";
+      sha256 = "0mrpsz80b6czyi2sayakazlbicd4f7qf28vzlji65jj31pzlc0qa";
     };
 
     outputs = [ "out" "jre" ];
