From: "Ingolf Wagner" <contact@ingolf-wagner.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navi: init 2.1.1
Date: Fri, 13 Mar 2020 09:46:36 +0000
Message-ID: <82476.patch.7d6b0f4cfe18@nixpkgs.nixlore.dev>
In-Reply-To: <82476@nixpkgs.nixlore.dev>
References: <82476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82476/commits/7d6b0f4cfe187af4e99c7f15e35dbb0940e511a9
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/navi/default.nix | 33 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/misc/navi/default.nix

diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
new file mode 100644
index 000000000000..21d506e8f4f2
--- /dev/null
+++ b/pkgs/applications/misc/navi/default.nix
@@ -0,0 +1,33 @@
+{ rustPlatform, fetchFromGitHub, stdenv, fzf, makeWrapper, openssl, pkgconfig }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "navi";
+  version = "2.1.1";
+
+  src = fetchFromGitHub {
+    owner = "denisidoro";
+    repo = "navi";
+    rev = "v${version}";
+    sha256 = "1195f7c3ij2mkv0k1h9fwn6jkyjb01w0p6mj2xc39w5f6i0c0hwp";
+  };
+
+  cargoSha256 = "0ks25w0dncaiw3ma05r8jrng3cczancrynnpgdksbvgz49lg3wjw";
+
+  postInstall = ''
+    mkdir -p $out/share/navi/
+    mv shell $out/share/navi/
+
+    wrapProgram "$out/bin/navi" \
+      --suffix "PATH" : "${fzf}/bin"
+  '';
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ makeWrapper pkgconfig ];
+
+  meta = with stdenv.lib; {
+    description = "An interactive cheatsheet tool for the command-line";
+    homepage = "https://github.com/denisidoro/navi";
+    license = licenses.asl20;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ mrVanDalo ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20016724d171..296a0abfb4d9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5240,6 +5240,8 @@ in
 
   nat-traverse = callPackage ../tools/networking/nat-traverse { };
 
+  navi = callPackage ../applications/misc/navi { };
+
   navilu-font = callPackage ../data/fonts/navilu { stdenv = stdenvNoCC; };
 
   nawk = callPackage ../tools/text/nawk { };
