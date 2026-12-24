From: "nima" <113363856+nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filestash: init at 0.6.0-unstable-2026-12-17
Date: Thu, 24 Dec 2026 12:54:53 +0000
Message-ID: <606902.patch.cca5a89aed91@nixpkgs.nixlore.dev>
In-Reply-To: <606902@nixpkgs.nixlore.dev>
References: <606902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606902/commits/cca5a89aed9105fe45bed4d2ef8401b4c7466891
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (deepseek-v4.1-flash)
---
 pkgs/by-name/fi/filestash/package.nix | 84 +++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/fi/filestash/package.nix

diff --git a/pkgs/by-name/fi/filestash/package.nix b/pkgs/by-name/fi/filestash/package.nix
new file mode 100644
index 000000000000..09ea80214b40
--- /dev/null
+++ b/pkgs/by-name/fi/filestash/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+}:
+let
+  rev = "387647097bc008b63895d07e768515e99569bd6b";
+
+  xtermJs = fetchurl {
+    url = "https://cdnjs.cloudflare.com/ajax/libs/xterm/3.12.2/xterm.js";
+    hash = "sha256-kmKnFnK+yIhGOrAALLJbBXQml6qPraKPLHz41N8KFvM=";
+  };
+
+  xtermFit = fetchurl {
+    url = "https://cdnjs.cloudflare.com/ajax/libs/xterm/3.12.2/addons/fit/fit.js";
+    hash = "sha256-NJ84uZRKbjotj1hgHNwdEuqkJXgrcaycw7RMRHwZ4lc=";
+  };
+
+  xtermCss = fetchurl {
+    url = "https://cdnjs.cloudflare.com/ajax/libs/xterm/3.12.2/xterm.css";
+    hash = "sha256-4NJwjyaTn7Tik3/1e0Ueyr512PH3kx/o7oyEDM2Xo7E=";
+  };
+in
+buildGoModule (finalAttrs: {
+  pname = "filestash";
+  version = "0.6.0-unstable-2026-12-17";
+
+  src = fetchFromGitHub {
+    owner = "mickael-kerjean";
+    repo = "filestash";
+    inherit rev;
+    hash = "sha256-zb9tqwRw7Zci8/tqwrsShvrAenmogDs85ccOGlcQtGI=";
+  };
+
+  vendorHash = "sha256-XuYX/+Deu5KMF9MBdn/ER0L94oiMmVGJyIPgDPjVjUk=";
+  __structuredAttrs = true;
+
+  tags = [ "fts5" ];
+  subPackages = [ "cmd" ];
+  env.CGO_ENABLED = 0;
+
+  postPatch = ''
+    substituteInPlace server/plugin/index.go \
+      --replace-fail 'plg_image_c' 'plg_image_golang'
+
+    mkdir -p server/plugin/plg_handler_console/src server/plugin/plg_widget_console/assets/vendor
+    cat ${xtermJs} ${xtermFit} > server/plugin/plg_handler_console/src/xterm.js
+    cp ${xtermCss} server/plugin/plg_handler_console/src/xterm.css
+    cp server/plugin/plg_handler_console/src/xterm.js server/plugin/plg_widget_console/assets/vendor/xterm.js
+    cp server/plugin/plg_handler_console/src/xterm.css server/plugin/plg_widget_console/assets/vendor/xterm.css
+
+    cat > server/pkg/env/constants_generated.go <<EOF
+    package env
+
+    var (
+      BUILD_REF  = "${rev}"
+      BUILD_DATE = "20261217"
+    )
+    EOF
+  '';
+
+  preBuild = ''
+    (cd server/pkg/mime && GOFLAGS=-mod=mod go run generator.go)
+  '';
+
+  postInstall = ''
+    if [ -e $out/bin/cmd ]; then
+      mv $out/bin/cmd $out/bin/filestash
+    elif [ -e $out/bin/main ]; then
+      mv $out/bin/main $out/bin/filestash
+    fi
+  '';
+
+  meta = {
+    description = "Web file manager supporting many storage backends";
+    homepage = "https://github.com/mickael-kerjean/filestash";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+    maintainers = with lib.maintainers; [ nimakalantar ];
+    platforms = lib.platforms.unix;
+    mainProgram = "filestash";
+  };
+})
