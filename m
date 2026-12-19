From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dux-icons: init at 2.2.0
Date: Sat, 19 Dec 2026 10:02:28 +0000
Message-ID: <604590.patch.e65f7e5abf92@nixpkgs.nixlore.dev>
In-Reply-To: <604590@nixpkgs.nixlore.dev>
References: <604590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604590/commits/e65f7e5abf92a1395a7ecf317ff48d814ff2e835
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-icons/package.nix | 45 +++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/du/dux-icons/package.nix

diff --git a/pkgs/by-name/du/dux-icons/package.nix b/pkgs/by-name/du/dux-icons/package.nix
new file mode 100644
index 000000000000..51755caa5423
--- /dev/null
+++ b/pkgs/by-name/du/dux-icons/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "dux-icons";
+  version = "2.2.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-icons";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zWdjF1x7T/Oz4GzOBOyqBpu+q7NYyIWInw1fzPGAZac=";
+  };
+
+  vendorHash = null;
+  subPackages = [ "cmd/dux-icons" ];
+
+  postInstall = ''
+    install -Dm644 NOTICE -t $out/share/doc/dux-icons
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Generate a Dux icon theme from a colour palette";
+    homepage = "https://github.com/duxlabs-dev/dux-icons";
+    changelog = "https://github.com/duxlabs-dev/dux-icons/releases/tag/v${finalAttrs.version}";
+    license = with lib.licenses; [
+      mit
+      asl20
+    ];
+    teams = [ lib.teams.duxlabs ];
+    mainProgram = "dux-icons";
+    platforms = lib.platforms.linux;
+  };
+})
