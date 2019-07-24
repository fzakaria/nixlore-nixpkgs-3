From: "Nick Novitski" <github@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperkit: init at 0.20190201
Date: Wed, 24 Jul 2019 21:53:20 +0000
Message-ID: <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
In-Reply-To: <65357@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357/commits/a97f9fa034cbf8b384d153ee530c4bb43eddc07d
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/hyperkit/default.nix       | 47 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/applications/virtualization/hyperkit/default.nix

diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
new file mode 100644
index 000000000000..22ba0e2b4aba
--- /dev/null
+++ b/pkgs/applications/virtualization/hyperkit/default.nix
@@ -0,0 +1,47 @@
+{ stdenv, lib, fetchFromGitHub
+, Hypervisor, vmnet, SystemConfiguration
+, xpc, libobjc, dtrace
+}:
+
+stdenv.mkDerivation rec {
+  pname   = "hyperkit";
+  version = "0.20190201"; # keep in sync with src.rev
+
+  src = fetchFromGitHub {
+    owner = "moby";
+    repo = "hyperkit";
+    rev = "64bbfbec66900334d91bb2ac32de60b5187cf6c9";
+    sha256 = "0ql581m5s65l5a7v61bxhl8x1213dl9f0h82lwjsaii4h240bvkf";
+  };
+
+  buildInputs = [ Hypervisor vmnet SystemConfiguration xpc libobjc dtrace ];
+
+  # 1. Don't use git to determine version
+  # 2. Include dtrace probes
+  prePatch = ''
+    substituteInPlace Makefile \
+      --replace 'shell git describe --abbrev=6 --dirty --always --tags' "v${version}" \
+      --replace 'shell git rev-parse HEAD' "${src.rev}" \
+      --replace 'PHONY: clean' 'PHONY:'
+    make src/include/xhyve/dtrace.h
+  '';
+
+  makeFlags = [
+    "CFLAGS+=-Wno-shift-sign-overflow"
+    ''CFLAGS+=-DVERSION=\"v${version}\"''
+    ''CFLAGS+=-DVERSION_SHA1=\"${src.rev}\"'' # required for vmnet
+  ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp build/hyperkit $out/bin
+  '';
+
+  meta = with lib; {
+    description = "A toolkit for embedding hypervisor capabilities in your application";
+    homepage = https://github.com/moby/hyperkit;
+    maintainers = with maintainers; [ nicknovitski ];
+    platforms = platforms.darwin;
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9584d65c8d2e..4fdcd278cb3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1662,6 +1662,12 @@ in
 
   hr = callPackage ../applications/misc/hr { };
 
+  hyperkit = callPackage ../applications/virtualization/hyperkit {
+    inherit (darwin.apple_sdk.frameworks) Hypervisor vmnet SystemConfiguration;
+    inherit (darwin.apple_sdk.libs) xpc;
+    inherit (darwin) libobjc dtrace;
+  };
+
   hyx = callPackage ../tools/text/hyx { };
 
   icdiff = callPackage ../tools/text/icdiff {};
