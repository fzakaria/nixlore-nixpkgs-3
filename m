From: "Manfred Macx" <mfmacx@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lastshelf: init at 1.5.2
Date: Fri, 01 Jan 2027 14:14:40 +0000
Message-ID: <610163.patch.9f17bfa40d31@nixpkgs.nixlore.dev>
In-Reply-To: <610163@nixpkgs.nixlore.dev>
References: <610163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610163/commits/9f17bfa40d3178083741407131bf7647ced860d5
X-GitHub-Login: manfredmacx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-6)
---
 pkgs/by-name/la/lastshelf/package.nix | 80 +++++++++++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/la/lastshelf/package.nix

diff --git a/pkgs/by-name/la/lastshelf/package.nix b/pkgs/by-name/la/lastshelf/package.nix
new file mode 100644
index 000000000000..7ad70c66ad55
--- /dev/null
+++ b/pkgs/by-name/la/lastshelf/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitea,
+  makeWrapper,
+  nix-update-script,
+  python3,
+}:
+
+let
+  python = python3.withPackages (ps: [
+    ps.certifi
+    ps.libtorrent-rasterbar
+  ]);
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  pname = "lastshelf";
+  version = "1.5.2";
+
+  src = fetchFromGitea {
+    domain = "git.thelastshelf.org";
+    owner = "thelastshelf";
+    repo = "lastshelf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7rKJ767dDUMVtWuq7kxaNvSuL/hNkBsoMMKP32BOUi8=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontBuild = true;
+
+  doCheck = true;
+
+  # Upstream's runner, which keeps the tests off the network. The full suite
+  # takes about half an hour and some files fail in the sandbox (they need git,
+  # Windows, or more), so only a fast subset runs here.
+  checkPhase = ''
+    runHook preCheck
+
+    HOME="$TMPDIR" ${python.interpreter} tests/run_all.py \
+      big_library calibre catalog connect data_folder donate download_plans \
+      engine extras memory method my_shelf names other_websites outside \
+      own_files packages plan_books qbit_flow reader routes seeders \
+      server_data share_scan slow_qbittorrent transfer two_copies \
+      whole_torrents
+
+    runHook postCheck
+  '';
+
+  # The tests serve and seed on loopback.
+  __darwinAllowLocalNetworking = true;
+
+  # Same file set as upstream's Dockerfile.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/share/lastshelf"
+    cp -r lastshelf*.py motor_piezas.py share_mine.py ui "$out/share/lastshelf/"
+
+    makeWrapper '${python.interpreter}' "$out/bin/lastshelf" \
+      --add-flags "-I $out/share/lastshelf/lastshelf.py"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Choose, download and read individual books from public shadow-library torrents";
+    homepage = "https://thelastshelf.org";
+    changelog = "https://git.thelastshelf.org/thelastshelf/lastshelf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ manfredmacx ];
+    mainProgram = "lastshelf";
+    platforms = lib.platforms.unix;
+  };
+})
