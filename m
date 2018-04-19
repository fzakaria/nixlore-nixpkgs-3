From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rw: mark as broken on darwin for now
Date: Thu, 19 Apr 2018 12:43:46 +0000
Message-ID: <39150.patch.305b75d3383d@nixpkgs.nixlore.dev>
In-Reply-To: <39150@nixpkgs.nixlore.dev>
References: <39150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39150/commits/305b75d3383d788098316da0fab0002892922b65
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For more info, see discussion starting here:
https://github.com/NixOS/nixpkgs/pull/39150#issuecomment-382725177
---
 pkgs/tools/misc/rw/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/rw/default.nix b/pkgs/tools/misc/rw/default.nix
index 3082b7491e73..345f26852dcb 100644
--- a/pkgs/tools/misc/rw/default.nix
+++ b/pkgs/tools/misc/rw/default.nix
@@ -22,5 +22,7 @@ stdenv.mkDerivation rec {
     '';
     license = licenses.isc;
     maintainers = with maintainers; [ dtzWill ];
+
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
