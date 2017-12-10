From: "System administrator" <root@nixos.gci.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Add go-ubiq to altcoins
Date: Sun, 10 Dec 2017 05:34:17 +0000
Message-ID: <32532.patch.ca09c3655237@nixpkgs.nixlore.dev>
In-Reply-To: <32532@nixpkgs.nixlore.dev>
References: <32532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32532/commits/ca09c3655237de39a35935b54806bb5ca3c0011b
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/altcoins/go-ubiq.nix | 38 ++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/applications/altcoins/go-ubiq.nix

diff --git a/pkgs/applications/altcoins/go-ubiq.nix b/pkgs/applications/altcoins/go-ubiq.nix
new file mode 100644
index 000000000000..3fa00be8d3c7
--- /dev/null
+++ b/pkgs/applications/altcoins/go-ubiq.nix
@@ -0,0 +1,38 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, go
+, gnumake
+, gcc
+}:
+
+with stdenv.lib;
+stdenv.mkDerivation rec {
+  name = "go-ubiq-${version}";
+  version = "1.5.12";
+  src = fetchFromGitHub {
+    owner = "ubiq";
+    repo = "go-ubiq";
+    rev = "v${version}";
+    sha256 = "0fdswpl0sc0cyidcnyhpxv360blbzrkkqrbmj449pi8ii0ybn33d";
+  };
+  buildInputs = [
+    go
+    gnumake
+    gcc
+  ];
+  dontStrip = true;
+  buildPhase = ''
+    make gubiq
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/bin/gubiq $out/bin
+  '';
+  meta = with stdenv.lib; {
+    homepage = https://ubiqsmart.com;
+    description = "Ubiq fork of Geth";
+    license = with licenses; [ lgpl3 gpl3 ];
+    maintainers = [ maintainers.offline ];
+  };
+}
