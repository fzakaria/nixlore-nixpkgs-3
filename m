From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/tests/docker-tools: check explicitly for file in exportImage
Date: Thu, 13 Feb 2020 22:41:36 +0000
Message-ID: <80068.patch.020e88bf7a46@nixpkgs.nixlore.dev>
In-Reply-To: <80068@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068/commits/020e88bf7a46a089b94cc6ae962d5bada7233341
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/docker-tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
index 1f0088d63fda..a3ab5826960e 100644
--- a/nixos/tests/docker-tools.nix
+++ b/nixos/tests/docker-tools.nix
@@ -381,7 +381,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
 
     with subtest("exportImage produces a valid tarball"):
         docker.succeed(
-            "tar -tf ${examples.exportBash} > /dev/null"
+            "tar -tf ${examples.exportBash} | grep '\./bin/bash' > /dev/null"
         )
   '';
 })
