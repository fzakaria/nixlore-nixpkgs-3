From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] metallb-speaker: init at 0.16.2
Date: Fri, 25 Dec 2026 15:07:44 +0000
Message-ID: <607251.patch.9616a121a221@nixpkgs.nixlore.dev>
In-Reply-To: <607251@nixpkgs.nixlore.dev>
References: <607251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607251/commits/9616a121a2211e69ee5e1d632c514434c07ffdb4
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-6
---
 pkgs/by-name/me/metallb-speaker/package.nix | 32 +++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/me/metallb-speaker/package.nix

diff --git a/pkgs/by-name/me/metallb-speaker/package.nix b/pkgs/by-name/me/metallb-speaker/package.nix
new file mode 100644
index 000000000000..da00730f8b9c
--- /dev/null
+++ b/pkgs/by-name/me/metallb-speaker/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  metallb-controller,
+}:
+
+buildGoModule {
+  pname = "metallb-speaker";
+
+  # `metallb-controller` has the update script for the two packages.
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
