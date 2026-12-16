From: "jakka" <jakka@jakka.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] navidromePlugins.listenbrainz-sync: init at 1.0.1
Date: Wed, 16 Dec 2026 09:20:16 +0000
Message-ID: <603119.patch.cee6afa1f2a7@nixpkgs.nixlore.dev>
In-Reply-To: <603119@nixpkgs.nixlore.dev>
References: <603119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603119/commits/cee6afa1f2a72e151d3bcf40c4cfe71669479c22
X-GitHub-Login: justjakka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/listenbrainz-sync/package.nix     | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix

diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix
new file mode 100644
index 000000000000..1e53ffdfe78b
--- /dev/null
+++ b/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildNavidromeRustPlugin,
+}:
+
+buildNavidromeRustPlugin (finalAttrs: {
+  pname = "listenbrainz-sync";
+  bundleName = "listenbrainz-sync";
+  version = "1.0.1";
+
+  src = fetchFromGitHub {
+    owner = "egecelikci";
+    repo = "navidrome-listenbrainz-plugin";
+    tag = finalAttrs.version;
+    hash = "sha256-U3T4Vu24G8AQ2f8ziAV8vihqaW6E6GjE8iNB8rCFNBM=";
+  };
+
+  cargoHash = "sha256-GRbauD8kEi9qCjN7gdSidwUmhY6ffJBs3lTI5IOJZ84=";
+
+  doCheck = true;
+
+  meta = {
+    description = "Two-way sync between Navidrome and ListenBrainz/CritiqueBrainz";
+    homepage = "https://github.com/egecelikci/navidrome-listenbrainz-plugin";
+    license = lib.licenses.gpl3;
+    sourceProvenance = with lib.sourceTypes; [ fromSource ];
+  };
+})
