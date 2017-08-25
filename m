From: "Isaac Shapira" <fresheyeball@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] keep dereferrence
Date: Fri, 25 Aug 2017 21:51:10 +0000
Message-ID: <28575.patch.a468d7a925bf@nixpkgs.nixlore.dev>
In-Reply-To: <28575@nixpkgs.nixlore.dev>
References: <28575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28575/commits/a468d7a925bff1d8853c964a397aeacf2f4fde41
X-GitHub-Login: Fresheyeball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubernetes/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/kubernetes/default.nix b/pkgs/applications/networking/cluster/kubernetes/default.nix
index 170abeda28fd..6b3f21087c09 100644
--- a/pkgs/applications/networking/cluster/kubernetes/default.nix
+++ b/pkgs/applications/networking/cluster/kubernetes/default.nix
@@ -60,6 +60,10 @@ stdenv.mkDerivation rec {
     $out/bin/kubectl completion bash > $out/share/bash-completion/completions/kubectl
   '';
 
+  preFixup = ''
+     find $out/bin -type f -exec remove-references-to -t ${go} '{}' +
+   '';
+
 
   meta = {
     description = "Production-Grade Container Scheduling and Management";
