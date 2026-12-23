From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] ledfx: remove aiosendspin as 14 is not compatible
Date: Wed, 23 Dec 2026 16:08:20 +0000
Message-ID: <606534.patch.69f6cd5e87e9@nixpkgs.nixlore.dev>
In-Reply-To: <606534@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534/commits/69f6cd5e87e9c69bc58153fc843788860e55fd55
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md | 2 ++
 pkgs/by-name/le/ledfx/package.nix    | 4 +++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index befc56ba0ca3..ff076cc74c60 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -50,6 +50,8 @@
 
 - `renovate` has been updated to major version 45, which contains breaking changes. See the [upstream release notes](https://github.com/renovatebot/renovate/releases/tag/45.0.0).
 
+- `ledfx` no longer includes suport for `aiosendspin` as the current 14.x version is incompatible with the project.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index 7a8e337ac48a..af14885623d8 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -19,6 +19,9 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = true;
 
   pythonRemoveDeps = [
+    # aiosendspin 14 is incompatible with the pyproject.toml requirement
+    # "aiosendspin>=9.1.1,<9.2.0; python_version >= '3.12'",
+    "aiosendspin"
     # not packaged
     "rpi-ws281x"
     "xled"
@@ -66,7 +69,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     packaging
     samplerate-ledfx
     audio-hotplug
-    aiosendspin
     pyflac
     dbus-fast
   ];
