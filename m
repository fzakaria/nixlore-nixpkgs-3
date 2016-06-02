From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] goPackages.go-git-ignore: init at 228fcfa2a06e870a3ef238d54c45ea847f492a37
Date: Thu, 02 Jun 2016 00:12:10 +0000
Message-ID: <15914.patch.6f442ca6c910@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/6f442ca6c910e36e89f81ea1d3639cfd73240843
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index ab74fdc8a374..b6b393503097 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2414,6 +2414,13 @@ let
     propagatedBuildInputs = [ go-base58 go-multihash ];
   };
 
+  go-git-ignore = buildFromGitHub rec {
+    rev    = "228fcfa2a06e870a3ef238d54c45ea847f492a37";
+    owner  = "sabhiram";
+    repo   = "go-git-ignore";
+    sha256 = "0xyj2zsxjjbyd3ppxvs294c8y2ip181dxhvycaxxx6qysbm2nlzj";
+  };
+
   stump = buildFromGitHub rec {
     rev    = "bdc01b1f13fc5bed17ffbf4e0ed7ea17fd220ee6";
     owner  = "whyrusleeping";
