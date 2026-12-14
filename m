From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] vvmd: init at 1.1-unstable-2026-02-10
Date: Mon, 14 Dec 2026 21:28:54 +0000
Message-ID: <602501.patch.f4f5cb51e0bc@nixpkgs.nixlore.dev>
In-Reply-To: <602501@nixpkgs.nixlore.dev>
References: <602501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602501/commits/f4f5cb51e0bc1cfd1b503f078ff056f6fdb3274e
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214212854.mRhxS7Or1CXh7ABGOOqqC7ylz1fv4c3E3Su8FnGzeZQ@z>

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/vv/vvmd/package.nix | 60 ++++++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/vv/vvmd/package.nix

diff --git a/pkgs/by-name/vv/vvmd/package.nix b/pkgs/by-name/vv/vvmd/package.nix
new file mode 100644
index 000000000000..e8dc6b34c038
--- /dev/null
+++ b/pkgs/by-name/vv/vvmd/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  c-ares,
+  curl,
+  glib,
+  libphonenumber,
+  meson,
+  mobile-broadband-provider-info,
+  modemmanager,
+  ninja,
+  pkg-config,
+  protobuf,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vvmd";
+  # Unstable includes systemd user units
+  version = "1.1-unstable-2026-02-10";
+
+  src = fetchFromGitLab {
+    owner = "kop316";
+    repo = "vvmd";
+    rev = "066f88db28a8268981e9739fd01227bae233a89b";
+    hash = "sha256-00ajwk8RveGPw6yuqD2bK43/ObvOteGpJ9yHcX+oBr8=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    c-ares
+    curl
+    glib
+    libphonenumber
+    mobile-broadband-provider-info
+    modemmanager
+    protobuf
+  ];
+
+  postPatch = ''
+    substituteInPlace "data/meson.build" --replace-fail \
+      "prefix / libdir / 'systemd/user'" "'${placeholder "out"}/share/systemd/user'"
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Visual Voicemail Daemon";
+    homepage = "https://gitlab.com/kop316/vvmd";
+    mainProgram = "vvmd";
+    license = with lib.licenses; [ gpl2Plus ];
+    maintainers = with lib.maintainers; [ ungeskriptet ];
+  };
+})
