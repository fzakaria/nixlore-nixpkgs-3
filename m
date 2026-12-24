From: "Katja Ramona Sophie Kwast (zaphyra)" <git@zaphyra.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] hare-message: init
Date: Thu, 24 Dec 2026 10:37:35 +0000
Message-ID: <606847.patch.31ed9c3985a6@nixpkgs.nixlore.dev>
In-Reply-To: <606847@nixpkgs.nixlore.dev>
References: <606847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606847/commits/31ed9c3985a67366df52e4757ba45ab612d63b68
X-GitHub-Login: katjakwast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hare-third-party/hare-message/default.nix | 32 +++++++++++++++++++
 pkgs/top-level/hare-third-party.nix           |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/hare-third-party/hare-message/default.nix

diff --git a/pkgs/development/hare-third-party/hare-message/default.nix b/pkgs/development/hare-third-party/hare-message/default.nix
new file mode 100644
index 000000000000..b3916eca444d
--- /dev/null
+++ b/pkgs/development/hare-third-party/hare-message/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenv,
+  hareHook,
+  fetchFromSourcehut,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare-message";
+  version = "0.26.3.0";
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = finalAttrs.pname;
+    tag = finalAttrs.version;
+    hash = "sha256-ec5UM/klBmn4b/Kq9g0/bzyxiYEDucI3jSNS/e63WZ4=";
+  };
+
+  nativeBuildInputs = [ hareHook ];
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://git.sr.ht/~sircmpwn/hare-message/";
+    description = "Internet message format implementation for Hare";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ zaphyra ];
+    inherit (hareHook.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/top-level/hare-third-party.nix b/pkgs/top-level/hare-third-party.nix
index 6dc7bc50bc69..a115efea5b7e 100644
--- a/pkgs/top-level/hare-third-party.nix
+++ b/pkgs/top-level/hare-third-party.nix
@@ -10,6 +10,7 @@ lib.makeScope newScope (
     hare-ev = callPackage ../development/hare-third-party/hare-ev { };
     hare-http = callPackage ../development/hare-third-party/hare-http { };
     hare-json = callPackage ../development/hare-third-party/hare-json { };
+    hare-message = callPackage ../development/hare-third-party/hare-message { };
     hare-ssh = callPackage ../development/hare-third-party/hare-ssh { };
     hare-toml = callPackage ../development/hare-third-party/hare-toml { };
     hare-png = callPackage ../development/hare-third-party/hare-png { };
