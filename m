From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/29] goPackages.go-ipfs-api: init at 7c354892da3abdaafb6ac576c100b259b1a73dac
Date: Thu, 02 Jun 2016 00:12:12 +0000
Message-ID: <15914.patch.4aed94b80b34@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/4aed94b80b34377f2c63963828caefe1bef28e1e
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index be4f83244ea0..1e2cfa423db9 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2435,6 +2435,16 @@ let
     sha256 = "010pgp6bd6dnl2cqg9nmxif30dgpaz07frhfk0hwl58yxv3a3vjh";
   };
 
+  go-ipfs-api = buildFromGitHub rec {
+    rev    = "7c354892da3abdaafb6ac576c100b259b1a73dac";
+    owner  = "ipfs";
+    repo   = "go-ipfs-api";
+    sha256 = "0n8k9ydn2l362vq0bpbjkciw08div3hpc22qygp6zsrlammizcvc";
+    propagatedBuildInputs = [
+      go-multiaddr go-multiaddr-net go-multipart-files tar-utils go-ipfs-util
+    ];
+  };
+
   ipfs = buildFromGitHub{
     rev = "7070b4d878baad57dcc8da80080dd293aa46cabd";
     version = "2016-01-12";
