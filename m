From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.mitmproxy: fetchurl -> fetchFromGitHub
Date: Mon, 09 May 2016 18:30:45 +0000
Message-ID: <15331.patch.a1d44a6b79ff@nixpkgs.nixlore.dev>
In-Reply-To: <15331@nixpkgs.nixlore.dev>
References: <15331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15331/commits/a1d44a6b79ffc4078eac3a3e88cd4bee8d8ce50b
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3b5f1a10d365..d3ff56d5c9f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12201,9 +12201,11 @@ in modules // {
     name = "${baseName}-${version}";
     version = "0.14";
 
-    src = pkgs.fetchurl {
-      url ="https://github.com/mitmproxy/mitmproxy/archive/v${version}.tar.gz";
-      sha256 = "072yihnrv78lffk2r12jk7phs4c8mc1gs4y96cp9rg63vw6w1fry";
+    src = pkgs.fetchFromGitHub {
+      owner = "mitmproxy";
+      repo = "mitmproxy";
+      rev = "v${version}";
+      sha256 = "1zxw4yviryy0v53vhccgqb7f5d3fga16dy9kp1xwp6b59w0fcc2g";
     };
 
     propagatedBuildInputs = with self; [
