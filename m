From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm-tools: fix misleading-indentation error
Date: Tue, 05 Sep 2017 09:43:00 +0000
Message-ID: <29010.patch.a6d08a32acd8@nixpkgs.nixlore.dev>
In-Reply-To: <29010@nixpkgs.nixlore.dev>
References: <29010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29010/commits/a6d08a32acd8f9a5a8d72537615f94090da5c7d3
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

disabling the warning fixes:

  tpm_present.c:358:5: error: this 'if' clause does not guard... [-Werror=misleading-indentation]
---
 pkgs/tools/security/tpm-tools/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/security/tpm-tools/default.nix b/pkgs/tools/security/tpm-tools/default.nix
index 8c68787db25f..62adf7f293c2 100644
--- a/pkgs/tools/security/tpm-tools/default.nix
+++ b/pkgs/tools/security/tpm-tools/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ perl ];
   buildInputs = [ trousers openssl opencryptoki ];
 
+  NIX_CFLAGS_COMPILE = [ "-Wno-error=misleading-indentation" ];
+
   meta = with stdenv.lib; {
     description = "Management tools for TPM hardware";
     longDescription = ''
