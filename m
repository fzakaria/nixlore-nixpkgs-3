From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Explain usage of unpackCmd
Date: Sun, 13 May 2018 09:01:12 +0000
Message-ID: <40425.patch.9b764b143562@nixpkgs.nixlore.dev>
In-Reply-To: <40425@nixpkgs.nixlore.dev>
References: <40425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40425/commits/9b764b1435627ff165b538124dc545c8a87a8f4f
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/avocode/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/avocode/default.nix b/pkgs/applications/graphics/avocode/default.nix
index 6102758efea6..7bcbc8f2e400 100644
--- a/pkgs/applications/graphics/avocode/default.nix
+++ b/pkgs/applications/graphics/avocode/default.nix
@@ -56,6 +56,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ unzip ];
 
+  # src is producing multiple folder on unzip so we must
+  # override unpackCmd to extract it into newly created folder
   unpackCmd = ''
     mkdir out
     unzip $curSrc -d out
