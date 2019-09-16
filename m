From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] health-check: whitespace between attributes
Date: Mon, 16 Sep 2019 15:08:45 +0000
Message-ID: <68916.patch.938188407936@nixpkgs.nixlore.dev>
In-Reply-To: <68916@nixpkgs.nixlore.dev>
References: <68916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68916/commits/93818840793620b11d73f9eac0ab29bea8154caa
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/health-check/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/health-check/default.nix b/pkgs/os-specific/linux/health-check/default.nix
index e76d77a44485..c90029907c0b 100644
--- a/pkgs/os-specific/linux/health-check/default.nix
+++ b/pkgs/os-specific/linux/health-check/default.nix
@@ -3,16 +3,21 @@
 stdenv.mkDerivation rec {
   pname = "health-check";
   version = "0.03.02";
+
   src = fetchurl {
     url = "https://kernel.ubuntu.com/~cking/tarballs/${pname}/${pname}-${version}.tar.gz";
     sha256 = "12n2qp5lrlahkgrkwy3mjm0nscz6yhhh80z4xmd2n96pn8f3d4hh";
   };
+
   buildInputs = [ json_c libbsd ];
+
   makeFlags = [ "JSON_OUTPUT=y" "FNOTIFY=y" ];
+
   installFlags = [
     "BINDIR=${placeholder "out"}/bin"
     "MANDIR=${placeholder "out"}/share/man/man8"
   ];
+
   meta = with lib; {
     description = "Process monitoring tool";
     homepage = "https://kernel.ubuntu.com/~cking/health-check/";
