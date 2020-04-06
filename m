From: "Robin B" <robin@broda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] acme.sh: fixup default.nix
Date: Mon, 06 Apr 2020 00:46:56 +0000
Message-ID: <84412.patch.2bc984ee865e@nixpkgs.nixlore.dev>
In-Reply-To: <84412@nixpkgs.nixlore.dev>
References: <84412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84412/commits/2bc984ee865ea8c51c8af254a590f0f4ec86be49
X-GitHub-Login: coderobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/acme.sh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/acme.sh/default.nix b/pkgs/tools/admin/acme.sh/default.nix
index 84936cdb1d5c..fc2c0e963e7e 100644
--- a/pkgs/tools/admin/acme.sh/default.nix
+++ b/pkgs/tools/admin/acme.sh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, openssl, socat, iproute, unixtools }:
+{ stdenv, lib, fetchFromGitHub, makeWrapper, curl, openssl, socat, iproute, unixtools, dnsutils }:
 stdenv.mkDerivation rec {
   pname = "acme.sh";
   version = "2.8.5";
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
           socat
           openssl
           curl
-          bind.dnsutils
+          dnsutils
           (if stdenv.isLinux then iproute else unixtools.netstat)
         ]
       }"
