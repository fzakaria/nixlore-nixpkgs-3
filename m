From: "Daniel Brockman" <daniel@brockman.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] solc: add explanation for why not fetchFromGitHub
Date: Mon, 05 Dec 2016 10:24:48 +0000
Message-ID: <20915.patch.63b0e869088e@nixpkgs.nixlore.dev>
In-Reply-To: <20915@nixpkgs.nixlore.dev>
References: <20915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20915/commits/63b0e869088e425bfca6e194faf6ffaa94e77b46
X-GitHub-Login: dbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/solc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/solc/default.nix b/pkgs/development/compilers/solc/default.nix
index e38983cea6ed..0935891dcbd5 100644
--- a/pkgs/development/compilers/solc/default.nix
+++ b/pkgs/development/compilers/solc/default.nix
@@ -4,6 +4,7 @@ stdenv.mkDerivation rec {
   version = "0.4.6";
   name = "solc-${version}";
 
+  # Cannot use `fetchFromGitHub' because of submodules
   src = fetchgit {
     url = "https://github.com/ethereum/solidity";
     rev = "2dabbdf06f414750ef0425c664f861aeb3e470b8";
