From: "Nick Sweeting" <git@sweeting.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] podcast-archiver: init at 2.3.5
Date: Thu, 17 Dec 2026 11:13:23 +0000
Message-ID: <603641.patch.93b2bb2276d8@nixpkgs.nixlore.dev>
In-Reply-To: <603641@nixpkgs.nixlore.dev>
References: <603641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603641/commits/93b2bb2276d8e0562a98d8c06c85bc00454519e9
X-GitHub-Login: pirate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217111323.Wfbqss8u_g46k6qguq0G9CAzXQUZuZaqO37FkcBIjy8@z>

Assisted-by: OpenAI Codex (GPT-6)
---
 pkgs/by-name/po/podcast-archiver/package.nix | 35 ++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/po/podcast-archiver/package.nix

diff --git a/pkgs/by-name/po/podcast-archiver/package.nix b/pkgs/by-name/po/podcast-archiver/package.nix
new file mode 100644
index 000000000000..9c6d7e509a4b
--- /dev/null
+++ b/pkgs/by-name/po/podcast-archiver/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  python3Packages,
+  versionCheckHook,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "podcast-archiver";
+  version = "2.3.5";
+  pyproject = true;
+  src = python3Packages.fetchPypi {
+    pname = "podcast_archiver";
+    inherit (finalAttrs) version;
+    hash = "sha256-HBV98SAtHOBeIwPX1ynk4eh7ogLLpvUcYCSziiI2uTc=";
+  };
+  build-system = [ python3Packages.poetry-core ];
+  dependencies = with python3Packages; [
+    feedparser
+    platformdirs
+    pydantic
+    python-slugify
+    pyyaml
+    requests
+    rich-click
+    tqdm
+  ];
+  pythonImportsCheck = [ "podcast_archiver.cli" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  meta = {
+    description = "Archive podcast episodes from RSS feeds";
+    homepage = "https://codeberg.org/janw/podcast-archiver";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.pirate ];
+    mainProgram = "podcast-archiver";
+  };
+})
