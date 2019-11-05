From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] ntopng: Let name be set automatically
Date: Tue, 05 Nov 2019 22:08:05 +0000
Message-ID: <72862.patch.b5bf838d3042@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862/commits/b5bf838d30423735dd25e6fa772d4489e47ac6e0
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Renaud <c0bw3b@users.noreply.github.com>
---
 pkgs/tools/networking/ntopng/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/ntopng/default.nix b/pkgs/tools/networking/ntopng/default.nix
index f1c5b3cd21bd..059616897a62 100644
--- a/pkgs/tools/networking/ntopng/default.nix
+++ b/pkgs/tools/networking/ntopng/default.nix
@@ -13,7 +13,7 @@ let
   };
 in stdenv.mkDerivation rec {
   version = "3.8";
-  name = "ntopng-${version}";
+  pname = "ntopng";
 
   src = fetchFromGitHub {
     owner = "ntop";
