From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] squid: 3.5.15 -> 3.5.17 (resolving CVE-2016-3947, CVE-2016-3948, CVE-2016-4051, CVE-2016-4052, CVE-2016-4053, CVE-2016-4054)
Date: Sat, 30 Apr 2016 16:52:28 +0000
Message-ID: <15114.patch.eb17cacf36b2@nixpkgs.nixlore.dev>
In-Reply-To: <15114@nixpkgs.nixlore.dev>
References: <15114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15114/commits/eb17cacf36b2735483fdf3af138eea9ef48f1ece
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

squid supplies patches for advisories, but patches for the above advisories applied together don't compile, hence the version bump for stable
---
 pkgs/servers/squid/squids.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/squid/squids.nix b/pkgs/servers/squid/squids.nix
index 948621de35bd..778936881a30 100644
--- a/pkgs/servers/squid/squids.nix
+++ b/pkgs/servers/squid/squids.nix
@@ -53,10 +53,10 @@ rec {
   };
 
   squid35 = squid30.merge rec {
-    name = "squid-3.5.15";
+    name = "squid-3.5.17";
     src = args.fetchurl {
       url = "http://www.squid-cache.org/Versions/v3/3.5/${name}.tar.bz2";
-      sha256 = "1cgy6ffyarqd35plqmqi3mrsp0941c6n55pr3zavp07ksj46wgzm";
+      sha256 = "1kdq778cm18ak4624gchmbi8avnzyvwgyzjplkd0fkcrgfs44bsf";
     };
     buildInputs = [openldap pam db cyrus_sasl libcap expat libxml2
       libtool openssl];
