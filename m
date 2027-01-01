From: "sorki" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] grub2_coreboot: init wrapper package
Date: Fri, 01 Jan 2027 15:03:58 +0000
Message-ID: <610183.patch.e3d0c4a4659b@nixpkgs.nixlore.dev>
In-Reply-To: <610183@nixpkgs.nixlore.dev>
References: <610183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610183/commits/e3d0c4a4659b5dca5da492f5b08c643e81cdd5d3
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grub2_coreboot/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/by-name/gr/grub2_coreboot/package.nix

diff --git a/pkgs/by-name/gr/grub2_coreboot/package.nix b/pkgs/by-name/gr/grub2_coreboot/package.nix
new file mode 100644
index 000000000000..0328ca84997e
--- /dev/null
+++ b/pkgs/by-name/gr/grub2_coreboot/package.nix
@@ -0,0 +1,11 @@
+{
+  grub2,
+  ...
+}@args:
+
+grub2.override (
+  {
+    corebootSupport = true;
+  }
+  // removeAttrs args [ "grub2" ]
+)
