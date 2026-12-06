From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nezha-agent: 2.5.2 -> 2.14.0
Date: Sun, 06 Dec 2026 06:03:04 +0000
Message-ID: <598215.patch.a997b3597006@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/a997b359700690220ef986d9a8fb6d072ee7eeac
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Helium
Assisted-by: pi (GPT-6.3 Astra)
---
 pkgs/by-name/ne/nezha-agent/package.nix               |  8 +++++---
 .../ne/nezha-agent/skip-unsupported-xattrs.patch      | 11 +++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ne/nezha-agent/skip-unsupported-xattrs.patch

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index e5322dacb966..937b27eca949 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.5.2";
+  version = "2.14.0";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n+YY+Wf/WZrrQR0RljwDyB8blqnnl39Sc5LbDeHrSy4=";
+    hash = "sha256-5FR0yIJqqM3PHYICMLGmYGqKA5pG3UWU1ajsX2Vtfco=";
   };
 
-  vendorHash = "sha256-Kvp7rxx70bOjsNB0uz3egIHz4e7O/5dYTfOeMexzOdI=";
+  vendorHash = "sha256-veGyaY5W6rbTUUN0ulp1SWC1FOjg3Cy/NpLPh2Bkh3k=";
+
+  patches = [ ./skip-unsupported-xattrs.patch ];
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/ne/nezha-agent/skip-unsupported-xattrs.patch b/pkgs/by-name/ne/nezha-agent/skip-unsupported-xattrs.patch
new file mode 100644
index 000000000000..1f0846350d5b
--- /dev/null
+++ b/pkgs/by-name/ne/nezha-agent/skip-unsupported-xattrs.patch
@@ -0,0 +1,11 @@
+--- a/cmd/agent/mcp_fs_metadata_linux_test.go
++++ b/cmd/agent/mcp_fs_metadata_linux_test.go
+@@ -17,5 +17,8 @@
+ 	for key, v := range attrs {
+ 		if err := unix.Setxattr(path, key, v, 0); err != nil {
++			if err == unix.EOPNOTSUPP {
++				t.Skipf("filesystem does not support %s: %v", key, err)
++			}
+ 			t.Fatal(err)
+ 		}
+ 	}
