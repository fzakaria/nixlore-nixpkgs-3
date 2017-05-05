From: "Vanessa McHale" <tmchale@wisc.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] init tw-rs at 0.1.25
Date: Fri, 05 May 2017 00:06:25 +0000
Message-ID: <25514.patch.2313150ee4ce@nixpkgs.nixlore.dev>
In-Reply-To: <25514@nixpkgs.nixlore.dev>
References: <25514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25514/commits/2313150ee4ce8ccd218eb18d0263771e690b2089
X-GitHub-Login: vmchale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tw-rs/default.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/misc/tw-rs/default.nix

diff --git a/pkgs/misc/tw-rs/default.nix b/pkgs/misc/tw-rs/default.nix
new file mode 100644
index 000000000000..899e3f2429e7
--- /dev/null
+++ b/pkgs/misc/tw-rs/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, rustPlatform, perl, zlib, openssl }:
+
+rustPlatform.buildRustPackage rec {
+  name = "tw-rs-${version}";
+  version = "0.1.25";
+
+  src = fetchFromGitHub {
+    owner = "vmchale";
+    repo = "tw-rs";
+    rev = "${version}";
+    sha256 = "1xydb0f1q02pv7vs28gqwsgmn55gh8zic302fnvagm9dgdvaqv96";
+  };
+  buildInputs = [ perl zlib openssl ];
+
+  depsSha256 = "1cgzh8bb0vvcfyzaw47xwm54w51xm7yw74s5pwrpfngdy3w9b4sp";
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp -p target/release/tw $out/bin/
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Twitter command-line interface written in rust";
+    homepage = https://github.com/vmchale/tw-rs;
+    license = licenses.bsd3;
+    #maintainers = with maintainers; [ gebner ];
+    platforms = platforms.all;
+  };
+}
