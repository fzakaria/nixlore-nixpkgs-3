From: "Anton Kesy" <anton@kesy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sendspin: pin aiosendspin to 10.2.2
Date: Mon, 28 Dec 2026 10:42:46 +0000
Message-ID: <608411.patch.21fa915732b5@nixpkgs.nixlore.dev>
In-Reply-To: <608411@nixpkgs.nixlore.dev>
References: <608411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608411/commits/21fa915732b53255bd063da094fdc787a780dec9
X-GitHub-Login: antonkesy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sendspin 9.1.0 requires aiosendspin~=10.2.2 and
aiosendspin-mpris~=2.1.1.
The aiosendspin 14.0.0 update removed names it imports, while
pythonRelaxDeps hid the version mismatch until the tests ran.
Build the application against the versions it requires and leave the
python3Packages versions alone, as music-assistant needs the newer ones.

Fixes #608399

Assisted-by: Claude Code 2.1.358 (claude-opus-5-6)
---
 pkgs/by-name/se/sendspin/package.nix | 32 ++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/sendspin/package.nix b/pkgs/by-name/se/sendspin/package.nix
index ac9ef2c73308..a54cbb2944b0 100644
--- a/pkgs/by-name/se/sendspin/package.nix
+++ b/pkgs/by-name/se/sendspin/package.nix
@@ -1,3 +1,31 @@
-{ python3Packages }:
-with python3Packages;
+{ python3 }:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = final: prev: {
+      # sendspin 9.1.0 requires aiosendspin~=10.2.2 and aiosendspin-mpris~=2.1.1,
+      # later major versions renamed or removed models it imports
+      aiosendspin = prev.aiosendspin.overridePythonAttrs (old: rec {
+        version = "10.2.2";
+        src = old.src.override {
+          tag = version;
+          hash = "sha256-Y8DXmuoQHXA3dtnQVGjp0sQX3R4NYjQVU2JtpsorqRQ=";
+        };
+        dependencies = old.dependencies ++ [ final.orjson ];
+      });
+
+      aiosendspin-mpris = prev.aiosendspin-mpris.overridePythonAttrs (old: rec {
+        version = "2.1.1";
+        src = old.src.override {
+          tag = "v${version}";
+          hash = "sha256-hOF6rTm0pppk+J7tTVaLDK5C1ofGXz1YU6RVGm92geQ=";
+        };
+        # pyproject.toml already has the right version, pyprojectVersionPatchHook would fail
+        nativeBuildInputs = [ ];
+      });
+    };
+  };
+in
+with python.pkgs;
 toPythonApplication sendspin
