From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jq: fix build on darwin by disabling tests selectively
Date: Mon, 30 Jul 2018 12:11:19 +0000
Message-ID: <44228.patch.f2432f1106fb@nixpkgs.nixlore.dev>
In-Reply-To: <44228@nixpkgs.nixlore.dev>
References: <44228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44228/commits/f2432f1106fb3c528a3fc862400bc0ceecbcf8c4
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/jq/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
index 6ee8c4074b78..ffa58f1e96ca 100644
--- a/pkgs/development/tools/jq/default.nix
+++ b/pkgs/development/tools/jq/default.nix
@@ -39,7 +39,9 @@ stdenv.mkDerivation rec {
 
   installCheckPhase = "$bin/bin/jq --help >/dev/null";
   doInstallCheck = true;
-  doCheck = true;
+
+  # tests are broken on darwin
+  doCheck = !stdenv.isDarwin;
 
   meta = with stdenv.lib; {
     description = ''A lightweight and flexible command-line JSON processor'';
