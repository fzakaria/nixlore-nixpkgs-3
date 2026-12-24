From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sneakernet: init
Date: Thu, 24 Dec 2026 10:37:36 +0000
Message-ID: <606847.patch.18290aaf47db@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/18290aaf47dbba32a4eaa3ac5f16c9110882bb82
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sneakernet/package.nix | 41 ++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sn/sneakernet/package.nix

diff --git a/pkgs/by-name/sn/sneakernet/package.nix b/pkgs/by-name/sn/sneakernet/package.nix
new file mode 100644
index 000000000000..1f97b8cae1ad
--- /dev/null
+++ b/pkgs/by-name/sn/sneakernet/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromSourcehut,
+  stdenv,
+  hareHook,
+  hareThirdParty,
+  scdoc,
+  ...
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sneakernet";
+  version = "0.0.0";
+
+  nativeBuildInputs = [
+    hareHook
+    scdoc
+  ];
+
+  buildInputs = with hareThirdParty; [
+    hare-ev
+    hare-message
+  ];
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = finalAttrs.pname;
+    hash = "sha256-P6h5V3LCm706je5le9Lz81QAETIm9Fnz2NpixatXoLU=";
+    rev = finalAttrs.version;
+  };
+
+  installFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "A decentralized message publication and distribution system that uses your feet";
+    maintainers = with lib.maintainers; [ zaphyra ];
+    mainProgram = "sneakerd";
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+
+})
