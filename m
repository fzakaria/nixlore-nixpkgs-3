From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] buildkite-agent2: provide `throw` for removed attribute
Date: Mon, 09 Sep 2019 20:31:35 +0000
Message-ID: <68378.patch.28e8b235f43a@nixpkgs.nixlore.dev>
In-Reply-To: <68378@nixpkgs.nixlore.dev>
References: <68378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68378/commits/28e8b235f43a725fd236b84c60137dee9e70e30f
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9de286369e04..33a707280bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9249,6 +9249,7 @@ in
   buck = callPackage ../development/tools/build-managers/buck { };
 
   buildkite-agent = buildkite-agent3;
+  buildkite-agent2 = throw "buildkite-agent2 is not supported anymore, use buildkite-agent instead";
   buildkite-agent3 = callPackage ../development/tools/continuous-integration/buildkite-agent { };
 
   libbpf = callPackage ../os-specific/linux/libbpf { };
