From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] openbsd.locale: add package
Date: Sun, 20 Dec 2026 17:42:32 +0000
Message-ID: <605140.patch.b90d5e9d9660@nixpkgs.nixlore.dev>
In-Reply-To: <605140@nixpkgs.nixlore.dev>
References: <605140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605140/commits/b90d5e9d9660ce55b1174dd0a397dbb3a7de33c7
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6.3-Astra)
---
 pkgs/os-specific/bsd/openbsd/pkgs/locale.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/locale.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/locale.nix b/pkgs/os-specific/bsd/openbsd/pkgs/locale.nix
new file mode 100644
index 000000000000..906fde1f63c9
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/locale.nix
@@ -0,0 +1,10 @@
+{ lib, mkDerivation }:
+mkDerivation {
+  path = "usr.bin/locale";
+
+  meta = {
+    description = "Display the current locale and character encoding";
+    license = lib.licenses.isc;
+    mainProgram = "locale";
+  };
+}
