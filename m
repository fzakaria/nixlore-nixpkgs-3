From: "8084" <klntsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moved `makeWrapper` to `nativeBuildInputs`
Date: Sat, 16 Mar 2019 19:27:24 +0000
Message-ID: <57766.patch.4b1d08558cee@nixpkgs.nixlore.dev>
In-Reply-To: <57766@nixpkgs.nixlore.dev>
References: <57766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57766/commits/4b1d08558cee6ebadd889e8a91aea1c36d81993d
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/retext/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/retext/default.nix b/pkgs/applications/editors/retext/default.nix
index ec34960e20d2..3288b8e90adc 100644
--- a/pkgs/applications/editors/retext/default.nix
+++ b/pkgs/applications/editors/retext/default.nix
@@ -41,7 +41,8 @@ in python.pkgs.buildPythonApplication {
 
   doCheck = false;
 
-  propagatedBuildInputs = [ makeWrapper pythonEnv ];
+  nativeBuildInputs = [ makeWrapper ];
+  propagatedBuildInputs = [ pythonEnv ];
 
   postInstall = ''
     mv $out/bin/retext $out/bin/.retext
