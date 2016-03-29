From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] squid: 3.5.1 -> 3.5.15 for CVE-2016-2571
Date: Tue, 29 Mar 2016 03:12:07 +0000
Message-ID: <14282.patch.75c90fff3952@nixpkgs.nixlore.dev>
In-Reply-To: <14282@nixpkgs.nixlore.dev>
References: <14282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14282/commits/75c90fff3952ca90a1b6ee35a8efc6ab6ea6a8b5
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/squid/squids.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/squid/squids.nix b/pkgs/servers/squid/squids.nix
index 35aea7aa1308..948621de35bd 100644
--- a/pkgs/servers/squid/squids.nix
+++ b/pkgs/servers/squid/squids.nix
@@ -53,10 +53,10 @@ rec {
   };
 
   squid35 = squid30.merge rec {
-    name = "squid-3.5.1";
+    name = "squid-3.5.15";
     src = args.fetchurl {
       url = "http://www.squid-cache.org/Versions/v3/3.5/${name}.tar.bz2";
-      sha256 = "0rfv1v5vkk7l08v4j16l0lz2grrzd8qf2n25i73qd7c8rgwd6a3x";
+      sha256 = "1cgy6ffyarqd35plqmqi3mrsp0941c6n55pr3zavp07ksj46wgzm";
     };
     buildInputs = [openldap pam db cyrus_sasl libcap expat libxml2
       libtool openssl];
