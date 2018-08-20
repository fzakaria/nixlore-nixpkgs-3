From: "Markov Dmitry" <markovdm@rdp.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Split outputs to out, dev and man
Date: Mon, 20 Aug 2018 14:49:18 +0000
Message-ID: <45385.patch.bf453ad4e567@nixpkgs.nixlore.dev>
In-Reply-To: <45385@nixpkgs.nixlore.dev>
References: <45385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45385/commits/bf453ad4e567836ec1030fd01ac588196f0b675f
X-GitHub-Login: dmmarkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cryptsetup/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/cryptsetup/default.nix b/pkgs/os-specific/linux/cryptsetup/default.nix
index 9bcfbeadca50..7a38c41bc341 100644
--- a/pkgs/os-specific/linux/cryptsetup/default.nix
+++ b/pkgs/os-specific/linux/cryptsetup/default.nix
@@ -7,6 +7,8 @@ assert enablePython -> python2 != null;
 stdenv.mkDerivation rec {
   name = "cryptsetup-2.0.4";
 
+  outputs = [ "out" "dev" "man" ];
+
   src = fetchurl {
     url = "mirror://kernel/linux/utils/cryptsetup/v2.0/${name}.tar.xz";
     sha256 = "0d2p9g2wqcv6l3671gvw96p16jadbgyh21ddy2bhqgi96dq3qflx";
