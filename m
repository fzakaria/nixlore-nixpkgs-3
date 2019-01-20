From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] acts: init at 1.3
Date: Sun, 20 Jan 2019 18:10:53 +0000
Message-ID: <54381.patch.6c2573aa4556@nixpkgs.nixlore.dev>
In-Reply-To: <54381@nixpkgs.nixlore.dev>
References: <54381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54381/commits/6c2573aa4556e40f1006aca13585f939c1278a2c
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/acts/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/tools/backup/acts/default.nix

diff --git a/pkgs/tools/backup/acts/default.nix b/pkgs/tools/backup/acts/default.nix
new file mode 100644
index 000000000000..42d528935212
--- /dev/null
+++ b/pkgs/tools/backup/acts/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchFromGitHub }:
+
+stdenv.mkDerivation rec {
+  pname = "acts";
+  version = "1.3";
+
+  src = fetchFromGitHub {
+    owner   = "alexjurkiewicz";
+    repo    = "acts";
+    rev     = version;
+    sha256  = "1gmhnksbmbn0icp7vqvzkh4i5hbar0k1l144j48rrsw8035sin6a";
+  };
+
+  dontBuild = true;
+
+  installPhase = ''
+    mkdir -p $out/{bin,etc}
+
+    mv acts $out/bin
+    mv acts.conf.sample $out/etc
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Another Calendar-based Tarsnap Script";
+    homepage = "https://github.com/alexjurkiewicz/acts";
+    license = licenses.publicDomain;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.asymmetric ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 907bc352b330..0eacca14f5f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -449,6 +449,8 @@ in
 
   actkbd = callPackage ../tools/system/actkbd { };
 
+  acts = callPackage ../tools/backup/acts { };
+
   adafruit-ampy = callPackage ../tools/misc/adafruit-ampy { };
 
   adlplug = callPackage ../applications/audio/adlplug { };
