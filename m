From: "Jorge Javier Araya Navarro" <jorge@esavara.cr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remedy: init at 1.1
Date: Wed, 02 Dec 2026 07:45:44 +0000
Message-ID: <596467.patch.6016569b5599@nixpkgs.nixlore.dev>
In-Reply-To: <596467@nixpkgs.nixlore.dev>
References: <596467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596467/commits/6016569b5599e325a88108dac0e3e790e6285233
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remedy manages license headers in source files and derives the copyright
years of each owner from the git history. It is the maintained fork of
fbiville/headache, which has been archived since 2022.

The JSON schema of this version is installed in $out/share/remedy and used
instead of downloading it from GitHub on every run.

Assisted-by: deepseek/deepseek-v4.1-flash
---
 pkgs/by-name/re/remedy/package.nix | 87 ++++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/re/remedy/package.nix

diff --git a/pkgs/by-name/re/remedy/package.nix b/pkgs/by-name/re/remedy/package.nix
new file mode 100644
index 000000000000..749b9af978f7
--- /dev/null
+++ b/pkgs/by-name/re/remedy/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  git,
+  nix-update-script,
+  runCommand,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "remedy";
+  version = "1.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "elzorrorebelde";
+    repo = "remedy";
+    # upstream tags have no "v" prefix
+    tag = finalAttrs.version;
+    hash = "sha256-lhT7LgcImCqMsI44zU5qbCogtW73k4HmIH1cQIHCuAA=";
+  };
+
+  vendorHash = "sha256-5Xakc3ou2xJWQKzpgHkv5xTihRtU+9pFD+Afbjoeiks=";
+
+  subPackages = [ "cmd/remedy" ];
+
+  # remedy downloads its JSON schema over HTTPS on every run
+  # (internal/pkg/core/environment.go). Point it at the schema shipped with this
+  # version instead, so that it validates offline and reproducibly.
+  postPatch = ''
+    substituteInPlace internal/pkg/core/environment.go \
+      --replace-fail \
+        "https://raw.githubusercontent.com/elzorrorebelde/remedy/master/docs/schema.json" \
+        "file://${placeholder "out"}/share/remedy/schema.json"
+  '';
+
+  postInstall = ''
+    install -Dm644 docs/schema.json $out/share/remedy/schema.json
+  '';
+
+  # only ./cmd/remedy is built, but the whole test suite should run
+  preCheck = ''
+    unset subPackages
+  '';
+
+  passthru.tests.smoke =
+    runCommand "${finalAttrs.pname}-smoke-test"
+      {
+        nativeBuildInputs = [
+          finalAttrs.finalPackage
+          git
+        ];
+      }
+      ''
+        export HOME=$(mktemp -d)
+        git init -q work && cd work
+        git config user.email "test@example.com"
+        git config user.name "Test"
+        printf 'package main\n' > main.go
+        git add -A && git commit -qm init
+        printf 'Copyright {{range .Owners}}{{.YearRange}} {{.Owner}}{{end}}\n' > license-header.txt
+        # `since` must be a full revision, which only exists after the first commit
+        cat > remedy.json <<EOF
+        {
+          "headerFile": "./license-header.txt",
+          "style": "SlashSlash",
+          "includes": ["**/*.go"],
+          "owners": [{ "identifier": "Test", "emails": ["test@example.com"], "since": "$(git rev-parse HEAD)" }]
+        }
+        EOF
+        remedy
+        grep -q 'Copyright' main.go
+        touch $out
+      '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility to manage license headers in source files";
+    homepage = "https://github.com/elzorrorebelde/remedy";
+    changelog = "https://github.com/elzorrorebelde/remedy/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "remedy";
+    maintainers = with lib.maintainers; [ elzorrorebelde ];
+  };
+})
