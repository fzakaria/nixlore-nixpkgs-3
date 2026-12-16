From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-linkedin: init at 26.11
Date: Wed, 16 Dec 2026 19:15:03 +0000
Message-ID: <603359.patch.9be1d10e8093@nixpkgs.nixlore.dev>
In-Reply-To: <603359@nixpkgs.nixlore.dev>
References: <603359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603359/commits/9be1d10e80936ab79f69521c027af4c1eda67c0a
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-linkedin/package.nix | 53 ++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ma/mautrix-linkedin/package.nix

diff --git a/pkgs/by-name/ma/mautrix-linkedin/package.nix b/pkgs/by-name/ma/mautrix-linkedin/package.nix
new file mode 100644
index 000000000000..cf571ae7d3f0
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-linkedin/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  mautrix-linkedin,
+  testers,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mautrix-linkedin";
+  tag = "v0.2611.0";
+  version = "26.11";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "linkedin";
+    tag = finalAttrs.tag;
+    hash = "sha256-If4IipwjrFEfAy84Ea2QWnynlbAHalX2vf3CszQaPYg=";
+  };
+
+  vendorHash = "sha256-mjL+Dyq/f1A1nShVXo0TH5VxuVFNvsG45OnUSfpW6O0=";
+
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
+  ];
+
+  # will become the default at the next release, other bridges already use it
+  tags = [ "goolm" ];
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = mautrix-linkedin;
+      version = "v${finalAttrs.version}";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/mautrix/linkedin";
+    description = "Matrix-LinkedIn DM puppeting bridge";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [
+      logn
+    ];
+    mainProgram = "mautrix-linkedin";
+  };
+})
