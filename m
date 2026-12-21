From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles-unwrapped: 67.11 -> 67.12
Date: Mon, 21 Dec 2026 20:41:27 +0000
Message-ID: <605701.patch.992c71b14fef@nixpkgs.nixlore.dev>
In-Reply-To: <605701@nixpkgs.nixlore.dev>
References: <605701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605701/commits/992c71b14fefe6ffe280363fb2bdcd42fb3a88a2
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottles-unwrapped/package.nix |  4 ++--
 .../bo/bottles-unwrapped/vulkan_icd.patch     | 22 +++++++++----------
 2 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bo/bottles-unwrapped/package.nix b/pkgs/by-name/bo/bottles-unwrapped/package.nix
index c8a200909a1d..413b779dabae 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/package.nix
+++ b/pkgs/by-name/bo/bottles-unwrapped/package.nix
@@ -39,13 +39,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "bottles-unwrapped";
-  version = "67.11";
+  version = "67.12";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
     repo = "bottles";
     tag = finalAttrs.version;
-    hash = "sha256-OQNOKrBl1oWiHJ0ZX9cMrRLCQpW6Qju3JMMTisvM5kc=";
+    hash = "sha256-ypI5SRZW6Vh7Ck+bC2iDbvf0KtxOaF0ThJArnUpIe50=";
   };
 
   patches = [
diff --git a/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch b/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
index e1c402727d89..f8c567cedc35 100644
--- a/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
+++ b/pkgs/by-name/bo/bottles-unwrapped/vulkan_icd.patch
@@ -1,15 +1,13 @@
 diff --git a/bottles/backend/utils/vulkan.py b/bottles/backend/utils/vulkan.py
-index 6673493..9191004 100644
+index 45f86e7e..7084ed65 100644
 --- a/bottles/backend/utils/vulkan.py
 +++ b/bottles/backend/utils/vulkan.py
-@@ -28,7 +28,9 @@ class VulkanUtils:
-         "/usr/share/vulkan",
-         "/etc/vulkan",
-         "/usr/local/share/vulkan",
--        "/usr/local/etc/vulkan",
-+        "/usr/local/etc/vulkan",
-+        "/run/opengl-driver/share/vulkan",
-+        "/run/opengl-driver-32/share/vulkan",
-     ]
-     if "FLATPAK_ID" in os.environ:
-         __vk_icd_dirs += [
+@@ -33,6 +33,8 @@ class VulkanUtils:
+             "/etc/vulkan",
+             "/usr/local/share/vulkan",
+             "/usr/local/etc/vulkan",
++            "/run/opengl-driver/share/vulkan",
++            "/run/opengl-driver-32/share/vulkan",
+         ]
+         if "FLATPAK_ID" in os.environ:
+             dirs += [
