From: "Justin Humm" <justin.humm@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotsies: init I did'nt find any licensing information, so dotsies is added as unfree.
Date: Wed, 12 Jul 2017 00:39:06 +0000
Message-ID: <27317.patch.c2d75b28ec55@nixpkgs.nixlore.dev>
In-Reply-To: <27317@nixpkgs.nixlore.dev>
References: <27317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27317/commits/c2d75b28ec556c52eb04cd09d3d38dba29ae9646
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/dotsies/default.nix | 63 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/data/fonts/dotsies/default.nix

diff --git a/pkgs/data/fonts/dotsies/default.nix b/pkgs/data/fonts/dotsies/default.nix
new file mode 100644
index 000000000000..1160c14cc6f8
--- /dev/null
+++ b/pkgs/data/fonts/dotsies/default.nix
@@ -0,0 +1,63 @@
+{ stdenv, fetchurl }:
+
+stdenv.mkDerivation rec {
+  name = "dotsies";
+
+  regular = fetchurl {
+    name = "dotsies-regular";
+    url = "http://dotsies.org/Dotsies.ttf";
+    sha256 = "0cg0ay1524k178rzaipx6nw7pv15ibwynpx2w4lp8h9xb10k40nn";
+  };
+
+  training-wheels = fetchurl {
+    name = "dotsies-training-wheel";
+    url = "http://dotsies.org/Dotsies%20Training%20Wheels.ttf";
+    sha256 = "10igqaw5c7a50vcyfnfm66bgx5vl4chb8a6kd9vsinpr2mc5ywnm";
+  };
+
+  wide = fetchurl {
+    name = "dotsies-wide";
+    url = "http://dotsies.org/Dotsies%20Wide.ttf";
+    sha256 = "0xpn0b5mvmilr3llmg0qf6a9dip4nwzllkzdg5svpz15i3kb2x39";
+  };
+
+  context = fetchurl {
+    name = "dotsies-context";
+    url = "http://dotsies.org/Dotsies%20Context.ttf";
+    sha256 = "11z834ipcfv7xp9znp1afsfgahbi5vgp863izlkksylp2wgm52dp";
+  };
+
+  striped = fetchurl {
+    name = "dotsies-striped";
+    url = "http://dotsies.org/Dotsies%20Striped.ttf";
+    sha256 = "1yf3b44ipi4fyvr56ac7bbm9id70bgsv63wr2iz4xc8a8wr18sli";
+  };
+
+  roman = fetchurl {
+    name = "dotsies-roman";
+    url = "http://dotsies.org/Dotsies%20Roman.ttf";
+    sha256 = "11n11m7wpnqa72i4dh7qx4lnpd183mljm1ir8asyncyvll1x2a5i";
+  };
+
+  unpackPhase = "true";
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp ${regular} $out/share/fonts/truetype/Dotsies.ttf
+    cp ${training-wheels} $out/share/fonts/truetype/Dotsies\ Training\ Wheels.ttf
+    cp ${wide} $out/share/fonts/truetype/Dotsies\ Wide.ttf
+    cp ${context} $out/share/fonts/truetype/Dotsies\ Context.ttf
+    cp ${striped} $out/share/fonts/truetype/Dotsies\ Striped.ttf
+    cp ${roman} $out/share/fonts/truetype/Dotsies\ Roman.ttf
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://dotsies.org/;
+    description = "Dotsies is a font that uses dots instead of letters.";
+    longDescription = ''
+      Dotsies is a font that uses dots instead of letters. Dotsies is optimized for reading. The letters in each word smoosh together, so words look like shapes.
+    '';
+    license = with licenses; [ unfree ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11e0e16fe475..5e78be84af9b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18876,4 +18876,6 @@ with pkgs;
   linode-cli = callPackage ../tools/virtualization/linode-cli { };
 
   hss = callPackage ../tools/networking/hss {};
+
+  dotsies = callPackage ../data/fonts/dotsies { };
 }
