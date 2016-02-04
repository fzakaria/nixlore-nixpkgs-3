From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hg-crecord: add curses to propagatedBuildInputs
Date: Thu, 04 Feb 2016 12:40:09 +0000
Message-ID: <12813.patch.3761af19e2d3@nixpkgs.nixlore.dev>
In-Reply-To: <12813@nixpkgs.nixlore.dev>
References: <12813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12813/commits/3761af19e2d3e5057853318a3c0116585b9d1627
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6757094e896..3f9c79dd6462 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8201,6 +8201,8 @@ in modules // {
       sha256 = "14x1k5k0jv3fiynpdfyp5zh4qvs4nr6qwy09chv3js3dhs5887ic";
     };
 
+    propagatedBuildInputs = [ modules.curses ];
+
     # crecord comes as just a bare directory
     configurePhase = " ";
     buildPhase = "${python.executable} -m compileall crecord";
