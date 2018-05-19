From: "Jens Binkert" <jensbin+git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openshift: add {bash,zsh}-completion
Date: Sat, 19 May 2018 08:34:45 +0000
Message-ID: <40761.patch.6f20bc3ef6a1@nixpkgs.nixlore.dev>
In-Reply-To: <40761@nixpkgs.nixlore.dev>
References: <40761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40761/commits/6f20bc3ef6a15778fa7bbd429be6aa9e69229986
X-GitHub-Login: jensbin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/openshift/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/networking/cluster/openshift/default.nix b/pkgs/applications/networking/cluster/openshift/default.nix
index 07c9e9ba6784..c4a2e93e139a 100644
--- a/pkgs/applications/networking/cluster/openshift/default.nix
+++ b/pkgs/applications/networking/cluster/openshift/default.nix
@@ -69,6 +69,12 @@ in stdenv.mkDerivation rec {
   installPhase = ''
     mkdir -p "$out/bin"
     cp -a "_output/local/bin/$(go env GOOS)/$(go env GOARCH)/"* "$out/bin/"
+    mkdir -p "$out/etc/bash_completion.d"
+    cp -a contrib/completions/bash/oc "$out/etc/bash_completion.d"
+    cp -a contrib/completions/bash/openshift "$out/etc/bash_completion.d"
+    mkdir -p "$out/share/zsh/site-functions"
+    cp -a contrib/completions/zsh/oc "$out/share/zsh/site-functions"
+    cp -a contrib/completions/zsh/openshift "$out/share/zsh/site-functions"
   '';
 
   preFixup = ''
