From: "rorosen" <robert.rose@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] k3s_1_34: mark as vulnerable/insecure due to EOL
Date: Sun, 13 Dec 2026 16:37:03 +0000
Message-ID: <601924.patch.51c837979cf4@nixpkgs.nixlore.dev>
In-Reply-To: <601924@nixpkgs.nixlore.dev>
References: <601924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601924/commits/51c837979cf40e81a1dbecca065e10b234d9e904
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://kubernetes.io/releases/1.34/

Not-cherry-picked-because: Package is dropped on master
---
 pkgs/applications/networking/cluster/k3s/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
index ea201b770d30..0214a4520973 100644
--- a/pkgs/applications/networking/cluster/k3s/default.nix
+++ b/pkgs/applications/networking/cluster/k3s/default.nix
@@ -12,7 +12,9 @@ let
   extraArgs = removeAttrs args [ "callPackage" ];
 in
 {
-  k3s_1_34 = forVersions ./1_34/versions.nix;
+  k3s_1_34 = (forVersions ./1_34/versions.nix).overrideAttrs {
+    meta.knownVulnerabilities = [ "k3s_1_34 has reached end-of-life on 2026-10-27" ];
+  };
   k3s_1_35 = forVersions ./1_35/versions.nix;
   k3s_1_36 = forVersions ./1_36/versions.nix;
   k3s_1_37 = forVersions ./1_37/versions.nix;
