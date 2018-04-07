From: "Daiderd Jordan" <daiderd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib: enableIfAvailable -> enableIfSupported
Date: Sat, 07 Apr 2018 09:42:00 +0000
Message-ID: <38544.patch.a4b0411cb7af@nixpkgs.nixlore.dev>
In-Reply-To: <38544@nixpkgs.nixlore.dev>
References: <38544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38544/commits/a4b0411cb7af0eb30d97b23e52c03c0658722070
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix                                  | 2 +-
 pkgs/os-specific/linux/systemd/default.nix    | 4 ++--
 pkgs/tools/package-management/nix/default.nix | 2 +-
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 8516cc1cd6f1..733b06f91948 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -87,5 +87,5 @@ rec {
         else { parsed = elem; };
     in lib.matchAttrs pattern platform;
 
-  enableIfAvailable = p: if p.meta.available or true then [ p ] else [];
+  enableIfSupported = p: lib.optional (p.meta.supported or true) p;
 }
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 7b3590e5c195..4867704202e7 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -42,8 +42,8 @@ in stdenv.mkDerivation rec {
     [ linuxHeaders libcap kmod xz pam acl
       /* cryptsetup */ libuuid glib libgcrypt libgpgerror libidn2
       libmicrohttpd ] ++
-      stdenv.lib.meta.enableIfAvailable kexectools ++
-      stdenv.lib.meta.enableIfAvailable libseccomp ++
+      stdenv.lib.meta.enableIfSupported kexectools ++
+      stdenv.lib.meta.enableIfSupported libseccomp ++
     [ libffi audit lz4 bzip2 libapparmor
       iptables gnu-efi
       # This is actually native, but we already pull it from buildPackages
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 677c3896fc12..72988d76c0f3 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -30,7 +30,7 @@ let
     buildInputs = [ curl openssl sqlite xz bzip2 ]
       ++ lib.optional (stdenv.isLinux || stdenv.isDarwin) libsodium
       ++ lib.optionals is20 [ brotli ] # Since 1.12
-      ++ lib.meta.enableIfAvailable libseccomp
+      ++ lib.meta.enableIfSupported libseccomp
       ++ lib.optional ((stdenv.isLinux || stdenv.isDarwin) && is20)
           (aws-sdk-cpp.override {
             apis = ["s3"];
