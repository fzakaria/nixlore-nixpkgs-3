From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] opencflite: fix libuuid usage
Date: Thu, 22 Mar 2018 02:55:04 +0000
Message-ID: <37606.patch.c5a59361e221@nixpkgs.nixlore.dev>
In-Reply-To: <37606@nixpkgs.nixlore.dev>
References: <37606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37606/commits/c5a59361e221d1a05e05dc9fe89a95692bf5ac1a
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/opencflite/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/darwin/opencflite/default.nix b/pkgs/os-specific/darwin/opencflite/default.nix
index 09a346e4446d..0c242f873aa9 100644
--- a/pkgs/os-specific/darwin/opencflite/default.nix
+++ b/pkgs/os-specific/darwin/opencflite/default.nix
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
     sha256 = "0jgmzs0ycl930hmzcvx0ykryik56704yw62w394q1q3xw5kkjn9v";
   };
 
-  configureFlags = [ "--with-uuid=${libuuid}" ];
+  configureFlags = stdenv.lib.optional (libuuid != null) "--with-uuid=${libuuid.dev}";
   buildInputs = [ icu tzdata.dev ];
   enableParallelBuilding = true;
 
