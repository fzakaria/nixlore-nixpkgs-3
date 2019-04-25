From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lorri: init at 2019-04-24
Date: Thu, 25 Apr 2019 13:45:39 +0000
Message-ID: <60211.patch.cea585d586e3@nixpkgs.nixlore.dev>
In-Reply-To: <60211@nixpkgs.nixlore.dev>
References: <60211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60211/commits/cea585d586e34e5f6e218e959eeb6b65f5f604ee
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/lorri/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  5 +++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/tools/misc/lorri/default.nix

diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
new file mode 100644
index 000000000000..87abd2a8efe7
--- /dev/null
+++ b/pkgs/tools/misc/lorri/default.nix
@@ -0,0 +1,29 @@
+{ stdenv, fetchFromGitHub, rustPlatform, CoreServices, Security, cf-private }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lorri";
+  version = "unstable-2019-04-24";
+
+  src = fetchFromGitHub {
+    owner = "target";
+    repo = pname;
+    rev = "71983296d121a8bc1af7dbeec78b7aa6dacf1e46";
+    sha256 = "0lkv4h1z04dfy30mckh8ni613jb8f045nzgy2ap6g49x456zipay";
+  };
+
+  BUILD_REV_COUNT = 1;
+
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ CoreServices Security cf-private /* for _CFURLResourceIsReachable */ ];
+
+  cargoSha256 = "0lx4r05hf3snby5mky7drbnp006dzsg9ypsi4ni5wfl0hffx3a8g";
+
+  # too complicated to setup, but Travis ensures a proper build
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Your project's nix-env";
+    homepage = https://github.com/target/lorri;
+    license = licenses.asl20;
+    maintainers = [ maintainers.marsam ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c39fafb320e7..b566128f4fa8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1626,6 +1626,11 @@ in
 
   long-shebang = callPackage ../misc/long-shebang {};
 
+  lorri = callPackage ../tools/misc/lorri {
+    inherit (darwin) cf-private;
+    inherit (darwin.apple_sdk.frameworks) CoreServices Security;
+  };
+
   numatop = callPackage ../os-specific/linux/numatop { };
 
   iio-sensor-proxy = callPackage ../os-specific/linux/iio-sensor-proxy { };
