From: "madashti23" <madashti23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rewuu-cli: init at 1.0.0
Date: Fri, 25 Dec 2026 21:00:49 +0000
Message-ID: <607395.patch.e61ffe5ae20b@nixpkgs.nixlore.dev>
In-Reply-To: <607395@nixpkgs.nixlore.dev>
References: <607395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607395/commits/e61ffe5ae20b04d2e4c0ecdf14bd2b1711082051
X-GitHub-Login: madashti23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225210049.bMv9oblXrYlZLf_VPeWNbArmdLciKznSvBGye8nrdQg@z>

Assisted-by: OpenClaw (model: opencode-go/deepseek-v4.1-flash)
---
 pkgs/by-name/re/rewuu-cli/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/re/rewuu-cli/package.nix

diff --git a/pkgs/by-name/re/rewuu-cli/package.nix b/pkgs/by-name/re/rewuu-cli/package.nix
new file mode 100644
index 000000000000..ae721320dca5
--- /dev/null
+++ b/pkgs/by-name/re/rewuu-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  makeWrapper,
+  curl,
+  jq,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "rewuu-cli";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "madashti23";
+    repo = "rewuu-cli-docker";
+    rev = "ecbe00ccd93b3acc4619a4031e7a800289110d68";
+    hash = "sha256-bEWgI2z8PAQePvyzXdK5tp/jCPHTCcmIYIsmBHEcdWY=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  strictDeps = true;
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 bin/rewuu $out/bin/rewuu
+    wrapProgram $out/bin/rewuu \
+      --prefix PATH : ${lib.makeBinPath [ curl jq ]}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "CLI for Rewuu Feedback Forms";
+    homepage = "https://rewuu.com";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ madashti23 ];
+    mainProgram = "rewuu";
+    platforms = lib.platforms.unix;
+  };
+}
