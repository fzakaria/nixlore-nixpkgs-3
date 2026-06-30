From: "Kieran Hannigan" <overyonderstudios@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.emuscv: init at 0-unstable-2026-10-14
Date: Tue, 30 Jun 2026 23:05:40 +0000
Message-ID: <537214.patch.a1b0fc12c34a@nixpkgs.nixlore.dev>
In-Reply-To: <537214@nixpkgs.nixlore.dev>
References: <537214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537214/commits/a1b0fc12c34a085d54e1991034c2d553ff21dad8
X-GitHub-Login: KaiStarkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 .../li/libretroPackages/cores/emuscv.nix      | 27 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/emuscv.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/emuscv.nix b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
new file mode 100644
index 000000000000..2c0b75faed5d
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/emuscv.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitLab,
+  mkLibretroCore,
+  stdenv,
+}:
+mkLibretroCore {
+  core = "emuscv";
+  version = "0-unstable-2026-10-14";
+
+  src = fetchFromGitLab {
+    owner = "MaaaX-EPOCH84";
+    repo = "libretro-emuscv";
+    rev = "33900ce24f45c429b533fdae7844e04d64a9a1b9";
+    hash = "sha256-TuhEeKAKZym4bUlKfhWCdZIqdOrynd3eut1qcTaBgvk=";
+  };
+
+  # Uses gcc by default, which doesn't link libstdc++
+  makeFlags = [ "CXX=${stdenv.cc.targetPrefix}c++" ];
+
+  meta = {
+    description = "Epoch/Yeno Super Cassette Vision emulator core for libretro";
+    homepage = "https://gitlab.com/MaaaX-EPOCH84/libretro-emuscv";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kaistarkk ];
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index 0a8296d5d411..681ad120dfce 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -64,6 +64,8 @@ lib.makeScope newScope (self: {
 
   eightyone = self.callPackage ./cores/eightyone.nix { };
 
+  emuscv = self.callPackage ./cores/emuscv.nix { };
+
   fbalpha2012 = self.callPackage ./cores/fbalpha2012.nix { };
 
   fbneo = self.callPackage ./cores/fbneo.nix { };
