From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Add files via upload
Date: Wed, 27 Mar 2019 17:58:39 +0000
Message-ID: <58453.patch.9de05b8cbf80@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/9de05b8cbf8086cf5d471f2a2394ae7e4781e3db
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/eclipse.nix | 9 +++++++++
 1 file changed, 9 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/eclipse.nix

diff --git a/pkgs/tools/security/ghidra/eclipse.nix b/pkgs/tools/security/ghidra/eclipse.nix
new file mode 100644
index 000000000000..ee290b17b975
--- /dev/null
+++ b/pkgs/tools/security/ghidra/eclipse.nix
@@ -0,0 +1,9 @@
+ghidraDevZip: {eclipses, fetchzip}:
+  eclipses.plugins.buildEclipseUpdateSite rec {
+    name = "GhidraDev";
+    version = "2.0.0";
+
+    sourceRoot = "."; #TODO I dont think this is correct but it works?
+
+    src = ghidraDevZip;
+    }
