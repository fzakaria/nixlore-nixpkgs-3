From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hetzner-kube: support for bash completion
Date: Thu, 07 Feb 2019 17:13:15 +0000
Message-ID: <55404.patch.1b398611159c@nixpkgs.nixlore.dev>
In-Reply-To: <55404@nixpkgs.nixlore.dev>
References: <55404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55404/commits/1b398611159c2e82ab1268f3b11dfa67026f9765
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/cluster/hetzner-kube/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/cluster/hetzner-kube/default.nix b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
index fe2420a719d5..1cd32c0d17cc 100644
--- a/pkgs/applications/networking/cluster/hetzner-kube/default.nix
+++ b/pkgs/applications/networking/cluster/hetzner-kube/default.nix
@@ -14,6 +14,11 @@ buildGoPackage {
 
   goPackagePath = "github.com/xetys/hetzner-kube";
 
+  postInstall = ''
+    mkdir -p $bin/share/bash-completion/completions
+    $bin/bin/hetzner-kube completion > $bin/share/bash-completion/completions/hetzner-kube
+  '';
+
   meta = {
     description = "A CLI tool for provisioning Kubernetes clusters on Hetzner Cloud";
     homepage = https://github.com/xetys/hetzner-kube;
