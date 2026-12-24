From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] sneakernet: init
Date: Thu, 24 Dec 2026 10:37:36 +0000
Message-ID: <606847.patch.35708afc18f3@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/35708afc18f349b92087e543e4b49d05bb4e1ad3
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sneakernet/package.nix | 45 ++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sn/sneakernet/package.nix

diff --git a/pkgs/by-name/sn/sneakernet/package.nix b/pkgs/by-name/sn/sneakernet/package.nix
new file mode 100644
index 000000000000..2a56dee3672d
--- /dev/null
+++ b/pkgs/by-name/sn/sneakernet/package.nix
@@ -0,0 +1,45 @@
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
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = with hareThirdParty; [
+    hare-ev
+    hare-message
+    hareHook
+    scdoc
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
+  postInstall = ''
+    make install-systemd SYSCONFDIR=$out
+  '';
+
+  meta = {
+    description = "A decentralized message publication and distribution system that uses your feet";
+    maintainers = with lib.maintainers; [ zaphyra ];
+    mainProgram = "sneakerd";
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+
+})
