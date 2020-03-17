From: "Konrad Borowski" <konrad@borowski.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rethinkdb: disable for aarch64-linux
Date: Tue, 17 Mar 2020 16:55:42 +0000
Message-ID: <82788.patch.7b1503ed6121@nixpkgs.nixlore.dev>
In-Reply-To: <82788@nixpkgs.nixlore.dev>
References: <82788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82788/commits/7b1503ed6121d4b6f9a855933de72a1adcdbafca
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/rethinkdb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/nosql/rethinkdb/default.nix b/pkgs/servers/nosql/rethinkdb/default.nix
index a56692cf1d5a..39154b5edaeb 100644
--- a/pkgs/servers/nosql/rethinkdb/default.nix
+++ b/pkgs/servers/nosql/rethinkdb/default.nix
@@ -54,5 +54,7 @@ stdenv.mkDerivation rec {
     license     = stdenv.lib.licenses.asl20;
     platforms   = stdenv.lib.platforms.linux;
     maintainers = with stdenv.lib.maintainers; [ thoughtpolice bluescreen303 ];
+    # causes "unsupported architecture" error
+    badPlatforms = [ "aarch64-linux" ];
   };
 }
