From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termcourse: init at 0.10.0
Date: Sat, 26 Dec 2026 10:30:12 +0000
Message-ID: <607584.patch.8a68306ef74e@nixpkgs.nixlore.dev>
In-Reply-To: <607584@nixpkgs.nixlore.dev>
References: <607584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607584/commits/8a68306ef74e46da458e39dd88e79f831365687f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termcourse/package.nix | 49 ++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/te/termcourse/package.nix

diff --git a/pkgs/by-name/te/termcourse/package.nix b/pkgs/by-name/te/termcourse/package.nix
new file mode 100644
index 000000000000..7212e2a79358
--- /dev/null
+++ b/pkgs/by-name/te/termcourse/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "termcourse";
+  version = "0.10.0";
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  src = fetchFromGitHub {
+    owner = "merefield";
+    repo = "termcourse";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-80sThsl4Xd5aQKbV45B37xtVRQab8RKalGbVItujjak=";
+  };
+
+  vendorHash = "sha256-ulw9WYZjYitFsQmRytRCThWOWosrm0OnqYdr2P+Jx3I=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=github.com/merefield/termcourse.buildVersion=${finalAttrs.version}"
+    "-X=github.com/merefield/termcourse/internal/update.releaseBuild=true"
+  ];
+
+  # internal/update tests expect releaseBuild not to be set via ldflags
+  preCheck = ''
+    unset ldflags
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Terminal client for Discourse with anonymous browsing, API key authentication, password and email-code login with MFA support, and browser sign-in including SSO";
+    homepage = "https://github.com/merefield/termcourse";
+    changelog = "https://github.com/merefield/termcourse/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "termcourse";
+  };
+})
