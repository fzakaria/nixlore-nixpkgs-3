From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metallb-speaker: init at 0.16.2
Date: Fri, 25 Dec 2026 15:07:44 +0000
Message-ID: <607251.patch.0c1518ff3800@nixpkgs.nixlore.dev>
In-Reply-To: <607251@nixpkgs.nixlore.dev>
References: <607251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607251/commits/0c1518ff38007bc614e74aa63b87e6699de73483
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-6
---
 pkgs/by-name/me/metallb-speaker/package.nix | 30 +++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/me/metallb-speaker/package.nix

diff --git a/pkgs/by-name/me/metallb-speaker/package.nix b/pkgs/by-name/me/metallb-speaker/package.nix
new file mode 100644
index 000000000000..98d206b83097
--- /dev/null
+++ b/pkgs/by-name/me/metallb-speaker/package.nix
@@ -0,0 +1,30 @@
+{
+  buildGoModule,
+  metallb-controller,
+}:
+
+buildGoModule {
+  pname = "metallb-speaker";
+
+  inherit (metallb-controller) version src vendorHash;
+
+  subPackages = [ "speaker" ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [ "-s" ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Kubernetes node agent that announces the IP addresses of `LoadBalancer` services";
+    mainProgram = "speaker";
+    inherit (metallb-controller.meta)
+      homepage
+      changelog
+      license
+      maintainers
+      platforms
+      ;
+  };
+}
