From: "Jean-Paul Calderone" <exarkun@twistedmatrix.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Drop the unzip buildInput.
Date: Tue, 09 Apr 2019 19:29:52 +0000
Message-ID: <59231.patch.00c344e914b6@nixpkgs.nixlore.dev>
In-Reply-To: <59231@nixpkgs.nixlore.dev>
References: <59231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59231/commits/00c344e914b64ae944ec14fd124c448f6eec4fcf
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is no longer used at all.
---
 pkgs/tools/networking/p2p/tahoe-lafs/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
index cfb7d67b21a7..e855996f7780 100644
--- a/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
+++ b/pkgs/tools/networking/p2p/tahoe-lafs/default.nix
@@ -50,8 +50,6 @@ pythonPackages.buildPythonApplication rec {
 
   nativeBuildInputs = with pythonPackages; [ sphinx texinfo wheel ];
 
-  buildInputs = with pythonPackages; [ unzip ];
-
   # The `backup' command requires `sqlite3'.
   propagatedBuildInputs = with pythonPackages; [
     twisted foolscap nevow simplejson zfec pycryptopp darcsver
