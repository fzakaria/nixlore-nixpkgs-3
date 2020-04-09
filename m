From: "marius david" <mariusdavid@laposte.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: copy windows library file to the lib output
Date: Thu, 09 Apr 2020 13:49:16 +0000
Message-ID: <84815.patch.92dd4d827837@nixpkgs.nixlore.dev>
In-Reply-To: <84815@nixpkgs.nixlore.dev>
References: <84815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84815/commits/92dd4d827837096a0f47622761084e091c5a57a4
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/builder.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/gcc/builder.sh b/pkgs/development/compilers/gcc/builder.sh
index b153687980a0..3de09882b08d 100644
--- a/pkgs/development/compilers/gcc/builder.sh
+++ b/pkgs/development/compilers/gcc/builder.sh
@@ -214,6 +214,8 @@ preInstall() {
 postInstall() {
     # Move runtime libraries to $lib.
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.so*" "$lib"
+    moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dll" "$lib"
+    moveToOutput "${targetConfig+$targetConfig/}lib/lib*.a" "$lib"
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.la"  "$lib"
     moveToOutput "${targetConfig+$targetConfig/}lib/lib*.dylib" "$lib"
     moveToOutput "share/gcc-*/python" "$lib"
