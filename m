From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] coredns: 005 -> 010
Date: Tue, 29 Aug 2017 19:03:09 +0000
Message-ID: <28709.patch.a8e381c724c6@nixpkgs.nixlore.dev>
In-Reply-To: <28709@nixpkgs.nixlore.dev>
References: <28709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28709/commits/a8e381c724c6b89ea7e5ef24d108646a57ffa6bd
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/coredns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
index eac9c9c6ef57..abe0c21fd97a 100644
--- a/pkgs/servers/dns/coredns/default.nix
+++ b/pkgs/servers/dns/coredns/default.nix
@@ -4,11 +4,11 @@ buildGoPackage rec {
   name = "coredns-${version}";
   version = "010";
 
-  goPackagePath = "github.com/miekg/coredns";
+  goPackagePath = "github.com/coredns/coredns";
   subPackages = [ "." ];
 
   src = fetchFromGitHub {
-    owner = "miekg";
+    owner = "coredns";
     repo = "coredns";
     rev = "v${version}";
     sha256 = "1f8jclm01w6sc4f7y1lk5gg9bgkvlfdlwh1p8z0sj0v619s68xcj";
