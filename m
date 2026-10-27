From: "Nomadcxx" <noovie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysc-greet: init at 1.4.0
Date: Tue, 27 Oct 2026 10:16:28 +0000
Message-ID: <579610.patch.b9cd8b02b4ee@nixpkgs.nixlore.dev>
In-Reply-To: <579610@nixpkgs.nixlore.dev>
References: <579610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579610/commits/b9cd8b02b4eebf6d3fd5129bdab079e6cabd42df
X-GitHub-Login: Nomadcxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/sy/sysc-greet/package.nix | 54 ++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/sy/sysc-greet/package.nix

diff --git a/pkgs/by-name/sy/sysc-greet/package.nix b/pkgs/by-name/sy/sysc-greet/package.nix
new file mode 100644
index 000000000000..f78802836d58
--- /dev/null
+++ b/pkgs/by-name/sy/sysc-greet/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "sysc-greet";
+  version = "1.4.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Nomadcxx";
+    repo = "sysc-greet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tFabcpG2D5baJDf+MxLlPMIrVndeoVj9LznXvsT6o+o=";
+  };
+
+  vendorHash = "sha256-6JhzDC7uu9RC4K9WJTzOR2DMo+nsUStrVQWl9KdecQw=";
+
+  subPackages = [ "cmd/sysc-greet" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+    "-X main.dataDir=${placeholder "out"}/share/sysc-greet"
+  ];
+
+  postInstall = ''
+    datadir=$out/share/sysc-greet
+    mkdir -p $datadir/borders $datadir/config
+    cp -r ascii_configs fonts themes wallpapers THIRD_PARTY_NOTICES.md $datadir/
+    cp cmd/sysc-greet/assets/borders/*.ans $datadir/borders/
+
+    # Compositor and kitty configs for the NixOS module to install under /etc/greetd
+    cp config/* $datadir/config/
+    substituteInPlace $datadir/config/* \
+      --replace-quiet /usr/local/bin/sysc-greet $out/bin/sysc-greet
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Graphical console greeter for greetd with ASCII art, themes and animated backgrounds";
+    homepage = "https://github.com/Nomadcxx/sysc-greet";
+    changelog = "https://github.com/Nomadcxx/sysc-greet/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nomadcxx ];
+    mainProgram = "sysc-greet";
+    platforms = lib.platforms.linux;
+  };
+})
