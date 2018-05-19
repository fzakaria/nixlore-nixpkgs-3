From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openshift: simplify shell completion installation
Date: Sat, 19 May 2018 08:34:46 +0000
Message-ID: <40761.patch.fccf7f1181ce@nixpkgs.nixlore.dev>
In-Reply-To: <40761@nixpkgs.nixlore.dev>
References: <40761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40761/commits/fccf7f1181cefef80d3c1a62a25511cce36e4ae2
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/openshift/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
index c4a2e93e139a..79eb8bb233c9 100644
--- a/pkgs/applications/networking/cluster/openshift/default.nix
+++ b/pkgs/applications/networking/cluster/openshift/default.nix
@@ -69,12 +69,8 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     cp -a "_output/local/bin/$(go env GOOS)/$(go env GOARCH)/"* "$out/bin/"
-    mkdir -p "$out/etc/bash_completion.d"
-    cp -a contrib/completions/bash/oc "$out/etc/bash_completion.d"
-    cp -a contrib/completions/bash/openshift "$out/etc/bash_completion.d"
-    mkdir -p "$out/share/zsh/site-functions"
-    cp -a contrib/completions/zsh/oc "$out/share/zsh/site-functions"
-    cp -a contrib/completions/zsh/openshift "$out/share/zsh/site-functions"
+    install -D -t "$out/etc/bash_completion.d" contrib/completions/bash/*
+    install -D -t "$out/share/zsh/site-functions" contrib/completions/zsh/*
   '';
 
   preFixup = ''
