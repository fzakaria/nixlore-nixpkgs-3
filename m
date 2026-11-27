From: "Irgendeinwer" <irgendeinwer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.material-osc: init at 0.0.16
Date: Fri, 27 Nov 2026 22:05:15 +0000
Message-ID: <594355.patch.069ffe1f857b@nixpkgs.nixlore.dev>
In-Reply-To: <594355@nixpkgs.nixlore.dev>
References: <594355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594355/commits/069ffe1f857b404478e1b4c9eef10989e2c00dde
X-GitHub-Login: Irgendeinwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/material-osc.nix | 56 ++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/mp/mpv/scripts/material-osc.nix

diff --git a/pkgs/by-name/mp/mpv/scripts/material-osc.nix b/pkgs/by-name/mp/mpv/scripts/material-osc.nix
new file mode 100644
index 000000000000..b3102db9dd1f
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/material-osc.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildLua,
+  curl,
+  fetchFromGitHub,
+  nix-update-script,
+  python3,
+}:
+
+buildLua (finalAttrs: {
+  pname = "material-osc";
+  version = "0.0.16";
+
+  src = fetchFromGitHub {
+    owner = "brahmkshatriya";
+    repo = "material-osc";
+    tag = finalAttrs.version;
+    hash = "sha256-RHodQogclCmWpv25Ou6egZox3PBPHzn099qArpvWkmo=";
+  };
+
+  dontBuild = false;
+
+  nativeBuildInputs = [
+    (python3.withPackages (ps: [ ps.fonttools ]))
+  ];
+
+  runtime-dependencies = [ curl ];
+
+  buildPhase = ''
+    runHook preBuild
+    python3 bundle.py "${finalAttrs.version}"
+    runHook postBuild
+  '';
+
+  scriptPath = "build/${finalAttrs.version}/scripts/material-osc.lua";
+
+  postInstall = ''
+    install -Dm644 "build/${finalAttrs.version}/fonts"/* -t "$out/share/fonts"
+  '';
+
+  passthru = {
+    fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Quality of life OSC for mpv";
+    homepage = "https://github.com/brahmkshatriya/material-osc";
+    license = [
+      lib.licenses.gpl3Only
+      lib.licenses.ofl
+      lib.licenses.asl20
+    ];
+    maintainers = [ lib.maintainers.irgendeinwer ];
+  };
+})
