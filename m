From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docker-machine-kvm2: test aarch64 build
Date: Tue, 28 Apr 2020 22:54:38 +0000
Message-ID: <86266.patch.417c0ac25862@nixpkgs.nixlore.dev>
In-Reply-To: <86266@nixpkgs.nixlore.dev>
References: <86266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86266/commits/417c0ac2586208b9f91acf938a7dbe9fef4eac15
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/docker-machine/kvm2.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
index fa33c2c4ee0f..6af1bf126b56 100644
--- a/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
+++ b/pkgs/applications/networking/cluster/docker-machine/kvm2.nix
@@ -5,6 +5,10 @@ buildGoModule rec {
 
   pname = "docker-machine-kvm2";
 
+  postPatch = ''
+    sed -i '/GOARCH=$*/d' Makefile
+  '';
+
   buildPhase = ''
     make docker-machine-driver-kvm2 COMMIT=${commit}
   '';
