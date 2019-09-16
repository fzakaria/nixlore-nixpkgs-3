From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cpustat: newlines between (most) attributes
Date: Mon, 16 Sep 2019 15:09:45 +0000
Message-ID: <68917.patch.d0c6414938ee@nixpkgs.nixlore.dev>
In-Reply-To: <68917@nixpkgs.nixlore.dev>
References: <68917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68917/commits/d0c6414938ee183e5df0f5136a1e66da5b4b148e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Exception is made for pname/version as is convention.
---
 pkgs/os-specific/linux/cpustat/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/cpustat/default.nix b/pkgs/os-specific/linux/cpustat/default.nix
index 8c0d206a8d1c..23ed2b07c966 100644
--- a/pkgs/os-specific/linux/cpustat/default.nix
+++ b/pkgs/os-specific/linux/cpustat/default.nix
@@ -3,15 +3,19 @@
 stdenv.mkDerivation rec {
   pname = "cpustat";
   version = "0.02.09";
+
   src = fetchurl {
     url = "https://kernel.ubuntu.com/~cking/tarballs/${pname}/${pname}-${version}.tar.xz";
     sha256 = "12xahv65yrhs5r830clkl1qnwg3dnrk5qn3zsznzbv1iy2f3cj7y";
   };
+
   buildInputs = [ ncurses ];
+
   installFlags = [
     "BINDIR=${placeholder "out"}/bin"
     "MANDIR=${placeholder "out"}/share/man/man8"
   ];
+
   meta = with lib; {
     description = "CPU usage monitoring tool";
     homepage = "https://kernel.ubuntu.com/~cking/cpustat/";
