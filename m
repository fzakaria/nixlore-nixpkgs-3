From: "Damien Cassou" <damien.cassou@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] README for building the nixos manual
Date: Mon, 21 Jul 2014 15:24:50 +0000
Message-ID: <3335.patch.c59dc1ddc08c@nixpkgs.nixlore.dev>
In-Reply-To: <3335@nixpkgs.nixlore.dev>
References: <3335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3335/commits/c59dc1ddc08c7f0fef10f55127b08a3fd86b9746
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/README | 12 ++++++++++++
 1 file changed, 12 insertions(+)
 create mode 100644 nixos/doc/manual/README

diff --git a/nixos/doc/manual/README b/nixos/doc/manual/README
new file mode 100644
index 000000000000..84ee3125983d
--- /dev/null
+++ b/nixos/doc/manual/README
@@ -0,0 +1,12 @@
+To build the manual, you need Nix installed on your system (no need
+for NixOs). To install Nix, follow the instructions at
+
+    https://nixos.org/nix/download.html
+
+When you have Nix on your system, in the root directory of the project
+(i.e., `nixpkgs`), run:
+
+    nix-build nixos/release.nix -A manual.x86_64-linux
+
+When this command successfully finishes, it will tell you were the
+manual got generated.
\ No newline at end of file
