From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] goPackages.go-multipart-files: init at 3be93d9f6b618f2b8564bfb1d22f1e744eabbae2
Date: Thu, 02 Jun 2016 00:12:11 +0000
Message-ID: <15914.patch.598935cd673f@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/598935cd673f6ab139172544f0d12b1c32af7b17
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index b6b393503097..be4f83244ea0 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2414,6 +2414,13 @@ let
     propagatedBuildInputs = [ go-base58 go-multihash ];
   };
 
+  go-multipart-files = buildFromGitHub rec {
+    rev    = "3be93d9f6b618f2b8564bfb1d22f1e744eabbae2";
+    owner  = "whyrusleeping";
+    repo   = "go-multipart-files";
+    sha256 = "0lf58q5nrxp10v7mj4b0lz01jz8is1xysxwdwkhhs88qxha8vm2f";
+  };
+
   go-git-ignore = buildFromGitHub rec {
     rev    = "228fcfa2a06e870a3ef238d54c45ea847f492a37";
     owner  = "sabhiram";
