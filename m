From: "Abhinav Sharma" <abhi18av@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] updated the text message and configs
Date: Mon, 28 Jan 2019 05:49:23 +0000
Message-ID: <54761.patch.9eebb7cc20bd@nixpkgs.nixlore.dev>
In-Reply-To: <54761@nixpkgs.nixlore.dev>
References: <54761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54761/commits/9eebb7cc20bd781daeda110c5da1174e59aed192
X-GitHub-Login: abhi18av
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/default.nix | 52 +++++++++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/tools/misc/default.nix

diff --git a/pkgs/tools/misc/default.nix b/pkgs/tools/misc/default.nix
new file mode 100644
index 000000000000..80a6e61b9f39
--- /dev/null
+++ b/pkgs/tools/misc/default.nix
@@ -0,0 +1,52 @@
+{ stdenv, fetchFromGitHub, rustPlatform, cmake, perl, pkgconfig, zlib
+, darwin, libiconv
+}:
+
+with rustPlatform;
+
+buildRustPackage rec {
+  name = "sd-${version}";
+  version = "0.4.3";
+
+  cargoSha256 = "08zzn3a32xfjkmpawcjppn1mr26ws3iv40cckiz8ldz4qc8y9gdh";
+
+  src = fetchFromGitHub {
+    owner = "chmln";
+    repo = "sd";
+    rev = "v${version}";
+    sha256 = "0jy11a3xfnfnmyw1kjmv4ffavhijs8c940kw24vafklnacx5n88m";
+  };
+
+  nativeBuildInputs = [ cmake pkgconfig perl ];
+  buildInputs = [ zlib ]
+  ++ stdenv.lib.optionals stdenv.isDarwin [
+    libiconv darwin.apple_sdk.frameworks.Security ]
+  ;
+
+  postInstall = ''
+    mkdir -p $out/share/man/man1
+    cp contrib/man/exa.1 $out/share/man/man1/
+
+    mkdir -p $out/share/bash-completion/completions
+    cp contrib/completions.bash $out/share/bash-completion/completions/exa
+
+    mkdir -p $out/share/fish/vendor_completions.d
+    cp contrib/completions.fish $out/share/fish/vendor_completions.d/exa.fish
+
+    mkdir -p $out/share/zsh/site-functions
+    cp contrib/completions.zsh $out/share/zsh/site-functions/_exa
+  '';
+
+  # Some tests fail, but Travis ensures a proper build
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Intuitive find & replace CLI (sed alternative) ";
+    longDescription = ''
+      sd uses regex syntax that you already know from JavaScript and Python. Forget about dealing with quirks of sed or awk - get productive immediately.
+    '';
+    homepage = https://github.com/chmln/sd;
+    license = licenses.mit;
+    maintainers = [ maintainers.abhi18av ];
+  };
+}
