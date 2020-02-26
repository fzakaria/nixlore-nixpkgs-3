From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mutt-trim: Init at 2020-02-26
Date: Wed, 26 Feb 2020 11:56:49 +0000
Message-ID: <81110.patch.a8851a396112@nixpkgs.nixlore.dev>
In-Reply-To: <81110@nixpkgs.nixlore.dev>
References: <81110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81110/commits/a8851a3961126519ec543f33ee281004781f9f30
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 .../mailreaders/mutt-trim/default.nix         | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/networking/mailreaders/mutt-trim/default.nix

diff --git a/pkgs/applications/networking/mailreaders/mutt-trim/default.nix b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
new file mode 100644
index 000000000000..2c37f784db5c
--- /dev/null
+++ b/pkgs/applications/networking/mailreaders/mutt-trim/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, perl, fetchFromGitHub }:
+
+stdenv.mkDerivation {
+  pname = "mutt-trim";
+  version = "2020-02-26";
+
+  src = fetchFromGitHub {
+    owner  = "Konfekt";
+    repo   = "mutt-trim";
+    rev    = "eeaacb886f78b00e704cb06faec7fd7d2dbb7caa";
+    sha256 = "0bl6msck0skys0vaaajax1ghbsidi6yvqzz8ns0vry41gmbyd176";
+  };
+
+  propagatedBuildInputs = [ perl ];
+
+  buildPhase = null;
+
+  installPhase = ''
+    mkdir -p $out/bin/
+    cp -v mutt-trim $out/bin/
+    chmod +x $out/bin/mutt-trim
+  '';
+
+  postFixup = ''
+    patchShebangs $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    description = "unclutter and normalize quoted text in an e-mail";
+    # no license yet
+    #license = ;
+    homepage = "https://github.com/Konfekt/mutt-trim";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 064ff0724d03..5e417b2cc239 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20814,6 +20814,8 @@ in
     withSidebar = true;
   };
 
+  mutt-trim = callPackage ../applications/networking/mailreaders/mutt-trim { };
+
   mwic = callPackage ../applications/misc/mwic {
     pythonPackages = python3Packages;
   };
