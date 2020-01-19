From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/tools/misc/h/default.nix
Date: Sun, 19 Jan 2020 08:56:49 +0000
Message-ID: <78017.patch.cdc1af71fc94@nixpkgs.nixlore.dev>
In-Reply-To: <78017@nixpkgs.nixlore.dev>
References: <78017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78017/commits/cdc1af71fc945c0d4bbdea64f7ba40f717888faa
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jon <jonringer@users.noreply.github.com>
---
 pkgs/tools/misc/h/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/h/default.nix b/pkgs/tools/misc/h/default.nix
index 13e845de60b3..de6de44584ae 100644
--- a/pkgs/tools/misc/h/default.nix
+++ b/pkgs/tools/misc/h/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
     cp up $out/bin/up
   '';
 
-  meta = {
+  meta = with stdenv.lib; {
     description = "faster shell navigation of projects";
     homepage = "https://github.com/zimbatm/h";
     license = stdenv.lib.licenses.mit;
