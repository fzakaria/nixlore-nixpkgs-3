From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! terraform: add plugins tests
Date: Thu, 04 Oct 2018 09:33:18 +0000
Message-ID: <47861.patch.bd0c87fd2b2a@nixpkgs.nixlore.dev>
In-Reply-To: <47861@nixpkgs.nixlore.dev>
References: <47861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47861/commits/bd0c87fd2b2a42259d299e944cb134fe66f54321
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index a52819a0cfcc..a4ffe27102a6 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -133,6 +133,8 @@ in rec {
     test = runCommand "terraform-plugin-test" { buildInputs = [terraform]; }
       ''
         set -e
+        # make it fail outside of sandbox
+        export HTTP_PROXY=http://127.0.0.1:0 HTTPS_PROXY=https://127.0.0.1:0
         cp ${mainTf} main.tf
         terraform init
         touch $out
