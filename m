From: "Florian Peter" <florian.peter@gmx.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scylladb: fix spacing in default.nix
Date: Mon, 07 Oct 2019 05:32:48 +0000
Message-ID: <70576.patch.bbaaefd366ee@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576/commits/bbaaefd366ee8e64405aa43e32852da7822db56d
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/scylladb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
index cadc07944bb9..144dc3923b8a 100644
--- a/pkgs/servers/scylladb/default.nix
+++ b/pkgs/servers/scylladb/default.nix
@@ -83,10 +83,12 @@ gcc8Stdenv.mkDerivation {
   configurePhase = ''
     ./configure.py --mode=release
   '';
+
   installPhase = ''
     mkdir $out
     cp -r * $out/
   '';
+
   meta = with stdenv.lib; {
     description = "NoSQL data store using the seastar framework, compatible with Apache Cassandra";
     homepage = "https://scylladb.com";
