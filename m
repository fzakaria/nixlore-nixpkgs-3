From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] power-calibrate: whitespace touchup
Date: Mon, 16 Sep 2019 15:01:49 +0000
Message-ID: <68911.patch.647a90fd925b@nixpkgs.nixlore.dev>
In-Reply-To: <68911@nixpkgs.nixlore.dev>
References: <68911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68911/commits/647a90fd925bb47423423b878faccf635be2c982
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/power-calibrate/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/power-calibrate/default.nix b/pkgs/os-specific/linux/power-calibrate/default.nix
index da83a3bc357c..75c6f1716fc5 100644
--- a/pkgs/os-specific/linux/power-calibrate/default.nix
+++ b/pkgs/os-specific/linux/power-calibrate/default.nix
@@ -3,14 +3,17 @@
 stdenv.mkDerivation rec {
   pname = "power-calibrate";
   version = "0.01.28";
+
   src = fetchurl {
     url = "https://kernel.ubuntu.com/~cking/tarballs/${pname}/${pname}-${version}.tar.gz";
     sha256 = "1miyjs0vngzfdlsxhn5gndcalzkh28grg4m6faivvp1c6mjp794m";
   };
+
   installFlags = [
     "BINDIR=${placeholder "out"}/bin"
     "MANDIR=${placeholder "out"}/share/man/man8"
   ];
+
   meta = with lib; {
     description = "Tool to calibrate power consumption";
     homepage = "https://kernel.ubuntu.com/~cking/power-calibrate/";
