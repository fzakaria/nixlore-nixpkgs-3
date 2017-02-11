From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgjwt: use dontBuild to disable buildPhase
Date: Sat, 11 Feb 2017 02:47:09 +0000
Message-ID: <22644.patch.7491a15ade1a@nixpkgs.nixlore.dev>
In-Reply-To: <22644@nixpkgs.nixlore.dev>
References: <22644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22644/commits/7491a15ade1a07b0756e85e69e6428925511d6df
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/pgjwt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/pgjwt/default.nix b/pkgs/servers/sql/postgresql/pgjwt/default.nix
index 9d045cae97fd..b4955f8184c2 100644
--- a/pkgs/servers/sql/postgresql/pgjwt/default.nix
+++ b/pkgs/servers/sql/postgresql/pgjwt/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     rev = "12a41eef15e6d3a22399e03178560d5174d496a3";
     sha256 = "1dgx7kqkf9d7j5qj3xykx238xm8jg0s6c8h7zyl4lx8dmbz9sgsv";
   };
-  buildPhase = "true";
+  dontBuild = true;
   installPhase = ''
     mkdir -p $out/bin  # current postgresql extension mechanism in nixos requires bin directory
     mkdir -p $out/share/extension
