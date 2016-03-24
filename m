From: "Moritz Ulrich" <moritz@tarn-vedra.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] systemd-cryptsetup-generator: Also build `systemd-cryptsetup`
Date: Thu, 24 Mar 2016 14:49:10 +0000
Message-ID: <14178.patch.faa79e60cc6b@nixpkgs.nixlore.dev>
In-Reply-To: <14178@nixpkgs.nixlore.dev>
References: <14178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14178/commits/faa79e60cc6b049786c4814f47e38bcc5e273a81
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/cryptsetup-generator.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix b/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix
index efad362e8863..69ba39616d7d 100644
--- a/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix
+++ b/pkgs/os-specific/linux/systemd/cryptsetup-generator.nix
@@ -11,11 +11,15 @@ stdenv.lib.overrideDerivation systemd (p: {
 
   buildPhase = ''
     make $makeFlags built-sources
+    make $makeFlags systemd-cryptsetup
     make $makeFlags systemd-cryptsetup-generator
   '';
 
   installPhase = ''
     mkdir -p $out/lib/systemd/system-generators/
     cp systemd-cryptsetup-generator $out/lib/systemd/system-generators/systemd-cryptsetup-generator
+
+    mkdir -p $out/lib/systemd/
+    cp systemd-cryptsetup $out/lib/systemd/systemd-cryptsetup
   '';
 })
