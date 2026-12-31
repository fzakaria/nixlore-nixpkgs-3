From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libgit2: shell out to ssh
Date: Thu, 31 Dec 2026 09:19:26 +0000
Message-ID: <609755.patch.96085794b832@nixpkgs.nixlore.dev>
In-Reply-To: <609755@nixpkgs.nixlore.dev>
References: <609755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609755/commits/96085794b832593358638f72fcd83041cd2b0f64
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgit2/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libgit2/package.nix b/pkgs/by-name/li/libgit2/package.nix
index 547855db92b2..0765228e916f 100644
--- a/pkgs/by-name/li/libgit2/package.nix
+++ b/pkgs/by-name/li/libgit2/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   python3,
   zlib,
-  libssh2,
+  openssh,
   openssl,
   pcre2,
   libiconv,
@@ -23,7 +23,9 @@
   version ? "1.9.7",
   hash ? "sha256-kBQqTxMIWMCZJA1SuxVb29Y7k+V1Y2qVR2EntoY4FUo=",
 }:
-
+let
+  openssh' = openssh.override { withPAM = false; }; # pam introduces a cyclic dependency here, and is only linked in sshd which libgit2 does not use
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgit2";
   inherit version;
@@ -45,6 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
     inherit hash;
   };
 
+  # default ssh command is usually found by $PATH, but for nixpkgs it makes sense to point it at openssh package
+  postPatch = ''
+    substituteInPlace src/libgit2/transports/ssh_exec.c \
+      --replace-fail 'const char *default_ssh_cmd = "ssh";' 'const char *default_ssh_cmd = "${lib.getExe openssh'}";'
+  '';
+
   cmakeFlags =
     (
       if lib.versionAtLeast finalAttrs.version "2" then
@@ -66,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     )
     ++ [
       "-DBUILD_SHARED_LIBS=${if staticBuild then "OFF" else "ON"}"
+      "-DUSE_SSH=exec"
     ]
     ++ lib.optionals stdenv.hostPlatform.isWindows [
       "-DDLLTOOL=${stdenv.cc.bintools.targetPrefix}dlltool"
@@ -85,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     zlib
-    libssh2
     openssl
     pcre2
     llhttp
