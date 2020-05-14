From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] TODO win-qemu
Date: Thu, 14 May 2020 18:56:18 +0000
Message-ID: <87837.patch.c5cdb2e85516@nixpkgs.nixlore.dev>
In-Reply-To: <87837@nixpkgs.nixlore.dev>
References: <87837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87837/commits/c5cdb2e8551690720c14cc7a2f2b6c71d5af9d54
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/driver/win-qemu/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/virtualization/driver/win-qemu/default.nix b/pkgs/applications/virtualization/driver/win-qemu/default.nix
index 97a1f0b3039b..e1f6be220c1d 100644
--- a/pkgs/applications/virtualization/driver/win-qemu/default.nix
+++ b/pkgs/applications/virtualization/driver/win-qemu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, p7zip }:
+{ stdenv, fetchurl, libarchive, msitools }:
 
 stdenv.mkDerivation  {
   name = "win-qemu-0.1.105-1";
@@ -12,8 +12,8 @@ stdenv.mkDerivation  {
   };
 
   buildPhase = ''
-    ${p7zip}/bin/7z x $src
-    '';
+    ${libarchive}/bin/bsdtar -xf $src
+  '';
 
   installPhase =
     let
@@ -22,7 +22,7 @@ stdenv.mkDerivation  {
       copy_agent = arch: ''
         mkdir -p $out/${arch}/qemuagent
         cp guest-agent/${if arch=="x86" then "qemu-ga-x86.msi" else "qemu-ga-x64.msi"} $out/${arch}/qemuagent/qemu-guest-agent.msi
-        (cd $out/${arch}/qemuagent; ${p7zip}/bin/7z x qemu-guest-agent.msi; rm qemu-guest-agent.msi)
+        (cd $out/${arch}/qemuagent; ${msitools}/bin/msiextract qemu-guest-agent.msi; rm qemu-guest-agent.msi)
         '';
       copy = arch: version: (copy_pvpanic arch version) + (copy_pciserial arch) + (copy_agent arch);
     in
