From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbsd.libcMinimal: preserve the _LIBC guard in sys/time.h
Date: Sun, 20 Dec 2026 05:40:37 +0000
Message-ID: <604944.patch.0c3f75ed9781@nixpkgs.nixlore.dev>
In-Reply-To: <604944@nixpkgs.nixlore.dev>
References: <604944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604944/commits/0c3f75ed9781abbee08914ee828bb422131905b7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
index c4cfab61fec7..0729717b6dbd 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libcMinimal/package.nix
@@ -84,7 +84,6 @@ mkDerivation {
     find include -type d -exec mkdir -p "$dev/{}" ';'
     find include '(' -type f -o -type l ')' -exec cp -pr "{}" "$dev/{}" ';'
     popd
-    substituteInPlace "$dev/include/sys/time.h" --replace "defined (_LIBC)" "true"
 
     pushd ${csu}
     find lib -type d -exec mkdir -p "$out/{}" ';'
