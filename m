From: "Matthew Harm Bekkema" <id@mbekkema.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] upower: use placeholder for sysconfdir
Date: Tue, 03 Dec 2019 09:56:21 +0000
Message-ID: <74903.patch.133f00f42853@nixpkgs.nixlore.dev>
In-Reply-To: <74903@nixpkgs.nixlore.dev>
References: <74903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74903/commits/133f00f4285312b92a7f8affce1911a0448a0f2a
X-GitHub-Login: mat8913
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/os-specific/linux/upower/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/upower/default.nix b/pkgs/os-specific/linux/upower/default.nix
index 76c410d76e0a..ab7f65925ee3 100644
--- a/pkgs/os-specific/linux/upower/default.nix
+++ b/pkgs/os-specific/linux/upower/default.nix
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
 
   installFlags = [
     "historydir=$(TMPDIR)/foo"
-    "sysconfdir=$(out)/etc"
+    "sysconfdir=${placeholder "out"}/etc"
   ];
 
   meta = with stdenv.lib; {
