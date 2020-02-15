From: "B" <32319131+btlvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] more specific security flags
Date: Sat, 15 Feb 2020 20:39:49 +0000
Message-ID: <80201.patch.64822f3b8128@nixpkgs.nixlore.dev>
In-Reply-To: <80201@nixpkgs.nixlore.dev>
References: <80201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80201/commits/64822f3b812805c0d73390ba2af3b2a701d95ed0
X-GitHub-Login: btlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/security/dumpasn1/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/dumpasn1/default.nix b/pkgs/tools/security/dumpasn1/default.nix
index 7c9d0a4fc65d..c3d1378c80ca 100644
--- a/pkgs/tools/security/dumpasn1/default.nix
+++ b/pkgs/tools/security/dumpasn1/default.nix
@@ -4,7 +4,8 @@ stdenv.mkDerivation rec {
   pname = "dumpasn1";
   version = "unstable-2014-06-26";
 
-  hardeningDisable = [ "all" ];
+  # uses constant for indenting
+  NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
 
   src = fetchFromGitHub {
     owner = "clibs";
