From: "Jakub Skokan" <jakub.skokan@havefun.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] perlPackages.X11ProtocolOther: init at 30
Date: Tue, 23 Oct 2018 06:58:58 +0000
Message-ID: <48857.patch.ce488d187ca0@nixpkgs.nixlore.dev>
In-Reply-To: <48857@nixpkgs.nixlore.dev>
References: <48857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48857/commits/ce488d187ca0653a3e27995d73d33df311d5f95d
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 0d6e1c7bfc6e..72460d7e00f4 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -17365,6 +17365,19 @@ let
     doCheck = false; # requires an X server
   };
 
+  X11ProtocolOther = buildPerlPackage rec {
+    name = "X11-Protocol-Other-30";
+    src = fetchurl {
+      url = "mirror://cpan/authors/id/K/KR/KRYDE/${name}.tar.gz";
+      sha256 = "1mambi57cdkj82wiw1l8y2f70a60qsamdas0165hlj10drryfgrj";
+    };
+    buildInputs = [ X11Protocol ];
+    meta = {
+      description = "Window manager things for client programs";
+      license = stdenv.lib.licenses.gpl3;
+    };
+  };
+
   X11GUITest = buildPerlPackage rec {
     name = "X11-GUITest-0.28";
     src = fetchurl {
