From: "James Kay" <james@hadean.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pssh: ensure runtime dependencies are propagated
Date: Thu, 19 Jul 2018 15:37:12 +0000
Message-ID: <43820.patch.107f61c98cec@nixpkgs.nixlore.dev>
In-Reply-To: <43820@nixpkgs.nixlore.dev>
References: <43820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43820/commits/107f61c98cec69c08b9e8cf4b1f67f1fac134c25
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/pssh/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/pssh/default.nix b/pkgs/tools/networking/pssh/default.nix
index 22c359620507..d8b7950f0440 100644
--- a/pkgs/tools/networking/pssh/default.nix
+++ b/pkgs/tools/networking/pssh/default.nix
@@ -20,6 +20,8 @@ pythonPackages.buildPythonApplication rec {
     done
   '';
 
+  propagatedBuildDependencies = [ openssh rsync ];
+
   meta = with stdenv.lib; {
     description = "Parallel SSH Tools";
     longDescription = ''
