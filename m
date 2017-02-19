From: "Florent Becker" <florent.becker@ens-lyon.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bind: enable DIG_SIGCHASE (fix #10728)
Date: Sun, 19 Feb 2017 09:32:14 +0000
Message-ID: <22989.patch.0d1607c625c5@nixpkgs.nixlore.dev>
In-Reply-To: <22989@nixpkgs.nixlore.dev>
References: <22989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22989/commits/0d1607c625c5da5f527f3b7b03edf9f7adf7d471
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/bind/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/dns/bind/default.nix b/pkgs/servers/dns/bind/default.nix
index 0741603b3ec6..8c6095467926 100644
--- a/pkgs/servers/dns/bind/default.nix
+++ b/pkgs/servers/dns/bind/default.nix
@@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
     "--without-python"
   ] ++ lib.optional (stdenv.isi686 || stdenv.isx86_64) "--enable-seccomp";
 
+  postConfigure = ''
+    STD_CDEFINES="-DDIG_SIGCHASE=1"
+    export STD_CDEFINES
+  '';
+
   postInstall = ''
     moveToOutput bin/bind9-config $dev
     moveToOutput bin/isc-config.sh $dev
