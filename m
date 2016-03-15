From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Temporary debug in cqlsh
Date: Tue, 15 Mar 2016 20:12:33 +0000
Message-ID: <13940.patch.deb3d32737f7@nixpkgs.nixlore.dev>
In-Reply-To: <13940@nixpkgs.nixlore.dev>
References: <13940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13940/commits/deb3d32737f7f75e4ba6e96a125e951e6b562006
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/default.nix b/pkgs/servers/nosql/cassandra/default.nix
index 233fd55e0b80..592d1c4d0033 100644
--- a/pkgs/servers/nosql/cassandra/default.nix
+++ b/pkgs/servers/nosql/cassandra/default.nix
@@ -25,7 +25,7 @@ let
           --prefix PATH : ${procps}/bin
       done
 
-      wrapProgram $out/bin/cqlsh --prefix PATH : ${python}/bin
+      sed -i '66s/pass/print "no readline"/' $out/bin/cqlsh.py
       '';
 
     meta = with stdenv.lib; {
