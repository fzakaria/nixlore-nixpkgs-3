From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdgpu-pro: 17.10 -> 17.50
Date: Sun, 04 Feb 2018 19:54:47 +0000
Message-ID: <34594.patch.915de654f3e6@nixpkgs.nixlore.dev>
In-Reply-To: <34594@nixpkgs.nixlore.dev>
References: <34594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34594/commits/915de654f3e6d4852edaebb4836d2e19916e2ca8
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/amdgpu-pro/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
index e7825a0ebd69..b0d3a1b54239 100644
--- a/pkgs/os-specific/linux/amdgpu-pro/default.nix
+++ b/pkgs/os-specific/linux/amdgpu-pro/default.nix
@@ -29,20 +29,18 @@ let
   ncurses5 = ncurses.override { abiVersion = "5"; };
 
 in stdenv.mkDerivation rec {
-
-  version = "17.10";
+  version = "17.50";
   pname = "amdgpu-pro";
-  build = "${version}-401251";
+  build = "${version}-511655";
 
   libCompatDir = "/run/lib/${libArch}";
 
   name = pname + "-" + version + (optionalString (!libsOnly) "-${kernelDir.version}");
 
   src = fetchurl {
-    url =
-    "https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-${build}.tar.xz";
-    sha256 = "004n0df8acjpjz72z3bjxb2a0b7qwln13jlknfn7xxqvhhwwy40a";
-    curlOpts = "--referer http://support.amd.com/en-us/kb-articles/Pages/AMD-Radeon-GPU-PRO-Linux-Beta-Driver%e2%80%93Release-Notes.aspx";
+    url = "https://www2.ati.com/drivers/linux/ubuntu/amdgpu-pro-${build}.tar.xz";
+    sha256 = "01zaf3z3wyc0np2jsw0b4dyq5y23g57k0c5x34g9ibfvgddzj8x6";
+    curlOpts = "--referer https://support.amd.com/en-us/kb-articles/Pages/Radeon-Software-for-Linux-Release-Notes.aspx";
   };
 
   hardeningDisable = [ "pic" "format" ];
