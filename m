From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] torch: read user PATH and LD_LIBRARY_PATH
Date: Mon, 14 Mar 2016 10:15:55 +0000
Message-ID: <13913.patch.56b34be00162@nixpkgs.nixlore.dev>
In-Reply-To: <13913@nixpkgs.nixlore.dev>
References: <13913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13913/commits/56b34be0016276b7bae8c7d4cfcafb90f813be9d
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/machine-learning/torch/torch-distro.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/machine-learning/torch/torch-distro.nix b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
index 88a3071d897c..c0c8c056ab5e 100644
--- a/pkgs/applications/science/machine-learning/torch/torch-distro.nix
+++ b/pkgs/applications/science/machine-learning/torch/torch-distro.nix
@@ -73,8 +73,8 @@ let
 
           for p in $out/bin/*; do
             wrapProgram $p \
-              --set LD_LIBRARY_PATH "${lib.makeSearchPath "lib" runtimeDeps_}" \
-              --set PATH "${lib.makeSearchPath "bin" runtimeDeps_}" \
+              --suffix LD_LIBRARY_PATH ';' "${lib.makeSearchPath "lib" runtimeDeps_}" \
+              --suffix PATH ';' "${lib.makeSearchPath "bin" runtimeDeps_}" \
               --suffix LUA_PATH ';' "\"$LUA_PATH\"" \
               --suffix LUA_PATH ';' "\"$out/share/lua/${lua.luaversion}/?.lua;$out/share/lua/${lua.luaversion}/?/init.lua\"" \
               --suffix LUA_CPATH ';' "\"$LUA_CPATH\"" \
