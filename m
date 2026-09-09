From: "Jasper Mayone" <nix@jaspermayone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] gh-teacher: init at 1.47.0
Date: Wed, 09 Sep 2026 23:05:20 +0000
Message-ID: <561754.patch.c17e953f4918@nixpkgs.nixlore.dev>
In-Reply-To: <561754@nixpkgs.nixlore.dev>
References: <561754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561754/commits/c17e953f49183782c6ca3a7ae309a42f3bd68eeb
X-GitHub-Login: jaspermayone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260909230520.apb4sIVwrL64j_vkeIIHrWMwME2fhfm9JWDttxk81xg@z>

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/gh/gh-teacher/package.nix | 53 ++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/gh/gh-teacher/package.nix

diff --git a/pkgs/by-name/gh/gh-teacher/package.nix b/pkgs/by-name/gh/gh-teacher/package.nix
new file mode 100644
index 000000000000..acb71a7e4465
--- /dev/null
+++ b/pkgs/by-name/gh/gh-teacher/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  gh,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "gh-teacher";
+  version = "1.47.0";
+
+  __structuredAttrs = true;
+
+  # The foundation50/gh-teacher repo only carries the release artifacts; the
+  # source lives in the classroom50 monorepo under cli/gh-teacher.
+  src = fetchFromGitHub {
+    owner = "foundation50";
+    repo = "classroom50";
+    tag = "cli-v${finalAttrs.version}";
+    hash = "sha256-tHv8jgzp6oFbUMpiFQR6iKnuN0/Vq+CGdTLrvGx5xkU=";
+  };
+
+  modRoot = "cli/gh-teacher";
+  vendorHash = "sha256-Nu7qfJ12FMN3Y7lfD0zbvU0EwSswV8PykWStP4WxUYc=";
+
+  # The repo root carries a go.work covering both extensions and their shared
+  # module. It is dev-only, and workspace mode makes `go mod vendor` fail. Each
+  # module also carries a relative `replace` for the shared module, so building
+  # one module on its own works with the workspace off.
+  env.GOWORK = "off";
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
+    description = "GitHub CLI extension for teachers using classroom50, a free alternative to GitHub Classroom";
+    homepage = "https://github.com/foundation50/gh-teacher";
+    changelog = "https://github.com/foundation50/classroom50/blob/cli-v${finalAttrs.version}/cli/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jaspermayone ];
+    mainProgram = "gh-teacher";
+    inherit (gh.meta) platforms;
+  };
+})
