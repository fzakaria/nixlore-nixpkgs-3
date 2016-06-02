From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/29] goPackages.go-random-files: init at 737479700b40b4b50e914e963ce8d9d44603e3c8
Date: Thu, 02 Jun 2016 00:12:05 +0000
Message-ID: <15914.patch.67c8bdc3eaab@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/67c8bdc3eaabba1f7ea0a44ecd7b6e6122193ca2
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index cb5263f450a4..acafb4d6235b 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2375,6 +2375,14 @@ let
     propagatedBuildInputs = [ go-humanize ];
   };
 
+  go-random-files = buildFromGitHub rec {
+    rev    = "737479700b40b4b50e914e963ce8d9d44603e3c8";
+    owner  = "jbenet";
+    repo   = "go-random-files";
+    sha256 = "1klpdc4qkrfy31r7qh00fcz42blswzabmcnry9byd5adhszxj9bw";
+    propagatedBuildInputs = [ go-random ];
+  };
+
   go-multiaddr = buildFromGitHub rec {
     rev    = "f3dff105e44513821be8fbe91c89ef15eff1b4d4";
     owner  = "jbenet";
