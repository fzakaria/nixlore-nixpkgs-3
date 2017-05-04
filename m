From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lambda-mod-zsh-theme: switch to date-based derivation name due to better readability
Date: Thu, 04 May 2017 05:45:12 +0000
Message-ID: <25492.patch.ca5c1951b53b@nixpkgs.nixlore.dev>
In-Reply-To: <25492@nixpkgs.nixlore.dev>
References: <25492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25492/commits/ca5c1951b53b5bf6445bb31e251a4e989f9f5319
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/lambda-mod-zsh-theme/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/shells/lambda-mod-zsh-theme/default.nix b/pkgs/shells/lambda-mod-zsh-theme/default.nix
index fec03027bd56..a9a6dc31a19a 100644
--- a/pkgs/shells/lambda-mod-zsh-theme/default.nix
+++ b/pkgs/shells/lambda-mod-zsh-theme/default.nix
@@ -3,8 +3,9 @@
 let
   repo = "lambda-mod-zsh-theme";
   rev = "c6445c79cbc73b85cc18871c216fb28ddc8b3d96";
+  version = "2017-04-05";
 in stdenv.mkDerivation {
-  name = "${repo}-${rev}";
+  name = "${repo}-${version}";
 
   src = fetchFromGitHub {
     inherit rev repo;
