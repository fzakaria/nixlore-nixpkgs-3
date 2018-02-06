From: "Adrien Devresse" <adrien.devresse@epfl.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lttng-ust: refactor
Date: Tue, 06 Feb 2018 13:35:18 +0000
Message-ID: <34661.patch.5119b53446d2@nixpkgs.nixlore.dev>
In-Reply-To: <34661@nixpkgs.nixlore.dev>
References: <34661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34661/commits/5119b53446d2bba4b77e875154bb7d88fa718212
X-GitHub-Login: adevress
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

liburcu appears in the public API of LTTNG: it should be a
propagatedBuildInputs.
---
 pkgs/development/tools/misc/lttng-ust/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/lttng-ust/default.nix b/pkgs/development/tools/misc/lttng-ust/default.nix
index 827ddedaee32..bfdebec154ad 100644
--- a/pkgs/development/tools/misc/lttng-ust/default.nix
+++ b/pkgs/development/tools/misc/lttng-ust/default.nix
@@ -20,11 +20,13 @@ stdenv.mkDerivation rec {
     sha256 = "1avx4p71g9m3zvynhhhysxnpkqyhhlv42xiv9502bvp3nwfkgnqs";
   };
 
-  buildInputs = [ liburcu python ];
+  buildInputs = [ python ];
 
   preConfigure = ''
     patchShebangs .
   '';
+  
+  propagatedBuildInputs = [ liburcu ];
 
   meta = with stdenv.lib; {
     description = "LTTng Userspace Tracer libraries";
