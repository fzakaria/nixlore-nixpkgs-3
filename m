From: "Denis Redozubov" <denis.redozubov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix helm2 Security handling
Date: Mon, 23 Mar 2020 14:48:08 +0000
Message-ID: <83219.patch.37fc7c3fce73@nixpkgs.nixlore.dev>
In-Reply-To: <83219@nixpkgs.nixlore.dev>
References: <83219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83219/commits/37fc7c3fce7342bd591509c3e9de7a3d7e138444
X-GitHub-Login: dredozubov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/helm2/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/helm2/default.nix b/pkgs/applications/networking/cluster/helm2/default.nix
index 6b07c7b0dd74..03862cd31325 100644
--- a/pkgs/applications/networking/cluster/helm2/default.nix
+++ b/pkgs/applications/networking/cluster/helm2/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles }:
+{ stdenv, buildGoModule, fetchFromGitHub, installShellFiles, Security }:
 
 buildGoModule rec {
   pname = "helm";
@@ -15,6 +15,8 @@ buildGoModule rec {
   subPackages = [ "cmd/helm" ];
   buildFlagsArray = [ "-ldflags=-w -s -X helm.sh/helm/v3/internal/version.version=v${version}" ];
 
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ Security ];
+
   nativeBuildInputs = [ installShellFiles ];
   postInstall = ''
     $out/bin/helm completion bash > helm.bash
