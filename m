From: "Neil Mayhew" <neil_mayhew@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] docker: make overridable
Date: Sat, 27 Apr 2019 15:32:37 +0000
Message-ID: <60328.patch.252bb326d583@nixpkgs.nixlore.dev>
In-Reply-To: <60328@nixpkgs.nixlore.dev>
References: <60328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60328/commits/252bb326d583a195a2600f04d076b153425197be
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index b634625206a6..40d4ea85b6a3 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -200,7 +200,7 @@ rec {
   # Get revisions from
   # https://github.com/docker/docker-ce/tree/v${version}/components/engine/hack/dockerfile/install/*
 
-  docker_18_09 = dockerGen rec {
+  docker_18_09 = makeOverridable dockerGen {
     version = "18.09.2";
     rev = "62479626f213818ba5b4565105a05277308587d5"; # git commit
     sha256 = "05kvpy1c4g661xfds6dfzb8r5q76ndblxjykfj06had18pv0xxd4";
