From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] paper-icon-theme: init at 2016-05-21
Date: Sun, 22 May 2016 13:50:07 +0000
Message-ID: <15619.patch.cb67a0f150df@nixpkgs.nixlore.dev>
In-Reply-To: <15619@nixpkgs.nixlore.dev>
References: <15619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15619/commits/cb67a0f150df1ccc88129e353f764af5f2420404
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/paper-icon-theme/default.nix | 28 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/data/icons/paper-icon-theme/default.nix

diff --git a/pkgs/data/icons/paper-icon-theme/default.nix b/pkgs/data/icons/paper-icon-theme/default.nix
new file mode 100644
index 000000000000..731d6158304b
--- /dev/null
+++ b/pkgs/data/icons/paper-icon-theme/default.nix
@@ -0,0 +1,28 @@
+{ stdenv, fetchFromGitHub, autoreconfHook }:
+
+stdenv.mkDerivation rec {
+  name = "${package-name}-${version}";
+  package-name = "paper-icon-theme";
+  version = "2016-05-21";
+
+  src = fetchFromGitHub {
+    owner = "snwh";
+    repo = package-name;
+    rev = "f2a34cab78df0fa7db5a10e93e633953cb7c1eb7";
+    sha256 = "0pk848jbskkwz7im73119hcrcyr5nim37jcdrhqf4cwrshmbcacq";
+  };
+
+  nativeBuildInputs = [ autoreconfHook ];
+
+  installPhase = ''
+    make install DESTDIR="$out"
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Modern icon theme designed around bold colours and simple geometric shapes";
+    homepage = http://snwh.org/paper;
+    license = with licenses; [ cc-by-sa-40 lgpl3 ];
+    platforms = platforms.all;
+    maintainers = with maintainers; [ romildo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2da9f2324223..207f2e445e98 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11588,6 +11588,8 @@ in
 
   opensans-ttf = callPackage ../data/fonts/opensans-ttf { };
 
+  paper-icon-theme = callPackage ../data/icons/paper-icon-theme { };
+
   pecita = callPackage ../data/fonts/pecita {};
 
   paratype-pt-mono = callPackage ../data/fonts/paratype-pt/mono.nix {};
