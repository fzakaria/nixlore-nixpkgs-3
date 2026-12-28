From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] k3s_1_34: mark as vulnerable/insecure due to EOL
Date: Mon, 28 Dec 2026 17:10:12 +0000
Message-ID: <608586.patch.6aaab04e9732@nixpkgs.nixlore.dev>
In-Reply-To: <608586@nixpkgs.nixlore.dev>
References: <608586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608586/commits/6aaab04e9732c0d1718e14a06ab65fbf9efa6b9b
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228171012.g7R4gY6WpRNgK1jlDwShttPy0r57QE68ihxmLj6QYQk@z>

See https://kubernetes.io/releases/1.34/

Not-cherry-picked-because: Package is dropped on master
---
 pkgs/applications/networking/cluster/rke2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/rke2/default.nix b/pkgs/applications/networking/cluster/rke2/default.nix
index b6a2ade730d9..d99d677ca84d 100644
--- a/pkgs/applications/networking/cluster/rke2/default.nix
+++ b/pkgs/applications/networking/cluster/rke2/default.nix
@@ -5,7 +5,9 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 rec {
-  rke2_1_34 = common (import ./1_34/versions.nix) extraArgs;
+  rke2_1_34 = (common (import ./1_34/versions.nix) extraArgs).overrideAttrs {
+    meta.knownVulnerabilities = [ "rke2_1_34 has reached end-of-life on 2026-10-27" ];
+  };
 
   rke2_1_35 = common (import ./1_35/versions.nix) extraArgs;
 
