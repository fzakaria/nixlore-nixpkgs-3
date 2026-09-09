From: "Jasper Mayone" <nix@jaspermayone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gh-student: init at 1.47.0
Date: Wed, 09 Sep 2026 23:05:21 +0000
Message-ID: <561754.patch.7cb1dd9a4926@nixpkgs.nixlore.dev>
In-Reply-To: <561754@nixpkgs.nixlore.dev>
References: <561754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754/commits/7cb1dd9a4926ad684ab8d893870bdc7e8eaf0fbb
X-GitHub-Login: jaspermayone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909230521.87n_p4Vzh0Ffucl1-nRrqs0-6FmJCWHcm2aCPO8fXvc@z>

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/gh/gh-student/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-student/package.nix

diff --git a/pkgs/by-name/gh/gh-student/package.nix b/pkgs/by-name/gh/gh-student/package.nix
new file mode 100644
index 000000000000..15cd5eddefa4
--- /dev/null
+++ b/pkgs/by-name/gh/gh-student/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  git,
+  gh,
+  gh-teacher,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gh-student";
+  inherit (gh-teacher) version src;
+
+  __structuredAttrs = true;
+
+  modRoot = "cli/gh-student";
+  vendorHash = "sha256-VzmXSUqRTsq/cMFumTVg0NmzYyMX8KWM5U4flmW98wI=";
+
+  # The repo root carries a go.work covering both extensions and their shared
+  # module. It is dev-only, and workspace mode makes `go mod vendor` fail. Each
+  # module also carries a relative `replace` for the shared module, so building
+  # one module on its own works with the workspace off.
+  env.GOWORK = "off";
+
+  # The accept tests shell out to git.
+  nativeCheckInputs = [ git ];
+
+  # Upstream also bakes in the commit and the build date, which would make the
+  # build unreproducible.
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=v${finalAttrs.version}"
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=cli-v(.*)" ];
+  };
+
+  meta = {
+    description = "GitHub CLI extension for students using classroom50, a free alternative to GitHub Classroom";
+    homepage = "https://github.com/foundation50/gh-student";
+    changelog = "https://github.com/foundation50/classroom50/blob/cli-v${finalAttrs.version}/cli/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jaspermayone ];
+    mainProgram = "gh-student";
+    inherit (gh.meta) platforms;
+  };
+})
