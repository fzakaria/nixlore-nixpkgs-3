From: "Jean-Paul Calderone" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] fix build on aarch64
Date: Tue, 09 Apr 2019 19:29:49 +0000
Message-ID: <59231.patch.03192d6ae2dc@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231/commits/03192d6ae2dc0cc829bca80ca7bb392ee14a7cff
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

numpy has not been a dependency since 2012.
apart from being unnecessary, numpy depends on openblas which fails to build on aarch64.

wheel seems to be a dependency.  without it "error: invalid command 'bdist_wheel'"
---
 pkgs/tools/networking/p2p/tahoe-lafs/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
index 3e9d1f9f5f7e..f42a443d6eb1 100644
--- a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
@@ -50,7 +50,7 @@ pythonPackages.buildPythonApplication rec {
 
   nativeBuildInputs = with pythonPackages; [ sphinx texinfo ];
 
-  buildInputs = with pythonPackages; [ unzip numpy mock ];
+  buildInputs = with pythonPackages; [ unzip mock wheel ];
 
   # The `backup' command requires `sqlite3'.
   propagatedBuildInputs = with pythonPackages; [
