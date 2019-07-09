From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [lxc] fix bash completions
Date: Tue, 09 Jul 2019 16:59:28 +0000
Message-ID: <64534.patch.062c584ba14d@nixpkgs.nixlore.dev>
In-Reply-To: <64534@nixpkgs.nixlore.dev>
References: <64534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64534/commits/062c584ba14d5fba298995c906882ba7b2f0c69e
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lxc/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/os-specific/linux/lxc/default.nix b/pkgs/os-specific/linux/lxc/default.nix
index a8668313465a..18174ab35da8 100644
--- a/pkgs/os-specific/linux/lxc/default.nix
+++ b/pkgs/os-specific/linux/lxc/default.nix
@@ -67,6 +67,22 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapPythonPrograms
+
+    pushd $out/share/bash-completion/completions/
+    mv lxc lxc-start
+    ln -sfn lxc-start lxc-attach
+    ln -sfn lxc-start lxc-cgroup
+    ln -sfn lxc-start lxc-console
+    ln -sfn lxc-start lxc-destroy
+    ln -sfn lxc-start lxc-device
+    ln -sfn lxc-start lxc-execute
+    ln -sfn lxc-start lxc-freeze
+    ln -sfn lxc-start lxc-info
+    ln -sfn lxc-start lxc-monitor
+    ln -sfn lxc-start lxc-snapshot
+    ln -sfn lxc-start lxc-stop
+    ln -sfn lxc-start lxc-unfreeze
+    popd
   '';
 
   meta = {
