From: "tuxnode" <tuxnode@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/packages/opengl: document Vulkan on non-NixOS
Date: Tue, 08 Dec 2026 09:10:22 +0000
Message-ID: <599127.patch.5aeb9a8745aa@nixpkgs.nixlore.dev>
In-Reply-To: <599127@nixpkgs.nixlore.dev>
References: <599127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599127/commits/5aeb9a8745aa21b304e75e4c66607acc6705b7ec
X-GitHub-Login: tuxnode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/packages/opengl.section.md | 32 ++++++++++++++++++++++++++++++++
 doc/redirects.json             |  3 +++
 2 files changed, 35 insertions(+)

diff --git a/doc/packages/opengl.section.md b/doc/packages/opengl.section.md
index 581e309909c9..dc1d8be3acbc 100644
--- a/doc/packages/opengl.section.md
+++ b/doc/packages/opengl.section.md
@@ -13,3 +13,35 @@ The NixOS desktop or other non-headless configurations are the primary target fo
 If you are using a non-NixOS GNU/Linux/X11 desktop with free software video drivers, consider launching OpenGL-dependent programs from Nixpkgs with Nixpkgs versions of `libglvnd` and `mesa` in `LD_LIBRARY_PATH`. For Mesa drivers, the Linux kernel version doesn't have to match nixpkgs.
 
 For proprietary video drivers, you might have luck with also adding the corresponding video driver package.
+
+## Vulkan {#sec-vulkan}
+
+On a non-NixOS GNU/Linux system, Vulkan applications from Nixpkgs can fail to initialize even when the distribution's Vulkan drivers work for system applications.
+Nixpkgs applications look for GPU driver libraries in `/run/opengl-driver`, which NixOS provides but most other distributions do not.
+The Nix-provided Vulkan loader may find the ICD manifests in `/usr/share/vulkan/icd.d`, but it cannot load the driver libraries they reference, because the Nix dynamic linker does not search the distribution's library directories.
+Common errors include:
+
+```
+Failed to create surface for any enabled backend: {}
+vkCreateInstance: Found no drivers!
+libvulkan_intel.so: cannot open shared object file: No such file or directory
+```
+
+Do not work around this by adding the distribution's library directory, such as `/usr/lib/x86_64-linux-gnu`, to `LD_LIBRARY_PATH`.
+That can mix the distribution's C library with Nix-built applications and cause errors such as `GLIBC_2.44 not found`.
+
+There are two ways to make the drivers available:
+
+- If you have root access, populate `/run/opengl-driver` with Nixpkgs graphics drivers.
+  For Home Manager users, the [`targets.genericLinux.gpu`](https://nix-community.github.io/home-manager/usage/gpu-non-nixos.html#sec-usage-gpu-non-nixos) option generates a setup script and a `tmpfiles.d` configuration that does this.
+  Applications then find the drivers without being wrapped.
+- Otherwise, launch the application with a Vulkan wrapper from [nixGL](https://github.com/nix-community/nixGL).
+  Use `nixVulkanIntel` for Mesa drivers or `nixVulkanNvidia` for the proprietary NVIDIA driver:
+
+  ```bash
+  nix run --impure github:nix-community/nixGL#nixVulkanIntel -- <program>
+  ```
+
+  When the application comes from a specific Nixpkgs revision, pass that revision with `--override-input nixpkgs` so that nixGL uses the same C library version.
+
+The wrapper provides Nix-built driver libraries and their dependencies, and points the Vulkan loader at the corresponding Nix ICD manifests.
diff --git a/doc/redirects.json b/doc/redirects.json
index 84a24e4d9aae..18bfe9620b27 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -5022,6 +5022,9 @@
   "nix-on-gnulinux": [
     "index.html#nix-on-gnulinux"
   ],
+  "sec-vulkan": [
+    "index.html#sec-vulkan"
+  ],
   "sec-shell-helpers": [
     "index.html#sec-shell-helpers"
   ],
