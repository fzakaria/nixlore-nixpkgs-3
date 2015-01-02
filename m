From: "John Wiegley" <johnw@newartisans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] gnupg: correct a typo in their source code
Date: Fri, 02 Jan 2015 20:53:23 +0000
Message-ID: <5535.patch.a00a8d071151@nixpkgs.nixlore.dev>
In-Reply-To: <5535@nixpkgs.nixlore.dev>
References: <5535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5535/commits/a00a8d0711512d8a38ddf4dc34c0458c9e140a01
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gnupg/20.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/gnupg/20.nix b/pkgs/tools/security/gnupg/20.nix
index 7bace2ef1c41..a584f2d1d853 100644
--- a/pkgs/tools/security/gnupg/20.nix
+++ b/pkgs/tools/security/gnupg/20.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation rec {
 
   patchPhase = ''
     find tests -type f | xargs sed -e 's@/bin/pwd@${coreutils}&@g' -i
+  '' + stdenv.lib.optionalString stdenv.isDarwin ''
+    find . -name pcsc-wrapper.c | xargs sed -i 's/typedef unsinged int pcsc_dword_t/typedef unsigned int pcsc_dword_t/'
+  '' + ''
     patch gl/stdint_.h < ${./clang.patch}
   '';
 
