From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nezha-agent: 2.5.2 -> 2.12.3
Date: Sun, 06 Dec 2026 06:03:04 +0000
Message-ID: <598215.patch.c02016795f5e@nixpkgs.nixlore.dev>
In-Reply-To: <598215@nixpkgs.nixlore.dev>
References: <598215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598215/commits/c02016795f5e0bd330efcb3ac4fe91d47505836c
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Gemini 4 Helium
---
 pkgs/by-name/ne/nezha-agent/package.nix               |  8 +++++---
 .../ne/nezha-agent/skip-unsupported-xattrs.patch      | 11 +++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ne/nezha-agent/skip-unsupported-xattrs.patch

diff --git a/pkgs/by-name/ne/nezha-agent/package.nix b/pkgs/by-name/ne/nezha-agent/package.nix
index e5322dacb966..b3ed7066789d 100644
--- a/pkgs/by-name/ne/nezha-agent/package.nix
+++ b/pkgs/by-name/ne/nezha-agent/package.nix
@@ -8,16 +8,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nezha-agent";
-  version = "2.5.2";
+  version = "2.12.3";
 
   src = fetchFromGitHub {
     owner = "nezhahq";
     repo = "agent";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n+YY+Wf/WZrrQR0RljwDyB8blqnnl39Sc5LbDeHrSy4=";
+    hash = "sha256-m9r81hKWmUpepj0FCYX8ih0L98JcbjdTNOhrcOh2DT8=";
   };
 
-  vendorHash = "sha256-Kvp7rxx70bOjsNB0uz3egIHz4e7O/5dYTfOeMexzOdI=";
+  vendorHash = "sha256-dPZKAv2ddO765H9iR9u4G+y62pYU3bbD8imAqFUhCHg=";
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
