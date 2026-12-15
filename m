From: "kpbaks" <kristoffer.pbs@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate-pretty-log: init at 0.8.2
Date: Tue, 15 Dec 2026 13:14:29 +0000
Message-ID: <602769.patch.0f6b0d712ff6@nixpkgs.nixlore.dev>
In-Reply-To: <602769@nixpkgs.nixlore.dev>
References: <602769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602769/commits/0f6b0d712ff6eb3562f8fa4acfcf5bde922d82b3
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/tanna.dev/renovate-pretty-log

Assisted-by: nix-init
---
 .../re/renovate-pretty-log/package.nix        | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/re/renovate-pretty-log/package.nix

diff --git a/pkgs/by-name/re/renovate-pretty-log/package.nix b/pkgs/by-name/re/renovate-pretty-log/package.nix
new file mode 100644
index 000000000000..705fea9e7851
--- /dev/null
+++ b/pkgs/by-name/re/renovate-pretty-log/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitLab,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "renovate-pretty-log";
+  version = "0.8.2";
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "tanna.dev";
+    repo = "renovate-pretty-log";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hfGmIGbqbMRLZ/UsVyJCcdGsBs0bc56hAdOzer2TgoM=";
+  };
+
+  vendorHash = "sha256-BZPZy8mL5XKn0+PenHcsPQ0j6c2NanS1JpV+zeXXcck=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${finalAttrs.version}"
+    "-X=main.commit=${finalAttrs.src.rev}"
+    "-X=main.date=1970-01-01T00:00:00Z"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utilities for exploring [Renovate](https://docs.renovatebot.com/) debug log files";
+    homepage = "https://gitlab.com/tanna.dev/renovate-pretty-log";
+    changelog = "https://gitlab.com/tanna.dev/renovate-pretty-log/-/releases/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ kpbaks ];
+    mainProgram = "renovate-pretty-log";
+  };
+})
