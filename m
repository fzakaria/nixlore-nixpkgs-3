From: "deliciouslytyped" <47436522+deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Create default.nix
Date: Wed, 27 Mar 2019 17:58:38 +0000
Message-ID: <58453.patch.8c00e067117b@nixpkgs.nixlore.dev>
In-Reply-To: <58453@nixpkgs.nixlore.dev>
References: <58453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58453/commits/8c00e067117b2882c193a01defa8975663ef402e
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
 create mode 100644 pkgs/tools/security/ghidra/default.nix

diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
new file mode 100644
index 000000000000..4be8322be383
--- /dev/null
+++ b/pkgs/tools/security/ghidra/default.nix
@@ -0,0 +1,8 @@
+{pkgs}:
+let
+  ghidra = pkgs.callPackage ./default.nix {};
+in
+{
+  inherit ghidra;
+  ghidraDev = (import ./eclipse.nix) (ghidra + "/lib/ghidra/Extensions/Eclipse/GhidraDev/GhidraDev-2.0.0.zip");
+}
