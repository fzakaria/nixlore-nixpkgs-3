From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsyncd: default read/write permissions should be nobody:nogroup
Date: Mon, 05 May 2014 13:10:59 +0000
Message-ID: <2525.patch.527fa0b19730@nixpkgs.nixlore.dev>
In-Reply-To: <2525@nixpkgs.nixlore.dev>
References: <2525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2525/commits/527fa0b19730a4257002c18a7157b0f005dba09b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/rsync/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 0b3343b67314..6a5c574f6383 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -30,6 +30,8 @@ stdenv.mkDerivation rec {
   buildInputs = stdenv.lib.optional enableACLs acl;
   nativeBuildInputs = [perl];
 
+  configureFlags = "--with-nobody-group=nogroup";
+
   meta = {
     homepage = http://samba.anu.edu.au/rsync/;
     description = "A fast incremental file transfer utility";
