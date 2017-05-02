From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] neovim-remote: 1.4.0 -> 1.6.0
Date: Tue, 02 May 2017 12:46:17 +0000
Message-ID: <25438.patch.21aad74d0f9b@nixpkgs.nixlore.dev>
In-Reply-To: <25438@nixpkgs.nixlore.dev>
References: <25438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25438/commits/21aad74d0f9ba9dee7899c80aa1c10e2768b0d31
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/neovim-remote.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/neovim/neovim-remote.nix b/pkgs/applications/editors/neovim/neovim-remote.nix
index 487d9c842b8c..cf4ea9df544e 100644
--- a/pkgs/applications/editors/neovim/neovim-remote.nix
+++ b/pkgs/applications/editors/neovim/neovim-remote.nix
@@ -4,17 +4,17 @@ with stdenv.lib;
 
 pythonPackages.buildPythonPackage rec {
   name = "neovim-remote-${version}";
-  version = "v1.4.0";
+  version = "v1.6.0";
   disabled = !pythonPackages.isPy3k;
 
   src = fetchFromGitHub {
     owner = "mhinz";
     repo = "neovim-remote";
     rev = version;
-    sha256 = "0msvfh27f56xj5ki59ikzavxz863nal5scm57n43618m49qzg8iz";
+    sha256 = "0x01zpmxi37jr7j2az2bd8902h7zhkpg6kpvc8xmll9f7703zz2l";
   };
 
-  propagatedBuildInputs = [ pythonPackages.neovim ];
+  propagatedBuildInputs = with pythonPackages; [ neovim psutil ];
 
   meta = {
     description = "A tool that helps controlling nvim processes from a terminal";
