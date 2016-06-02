From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/29] goPackages.go-ipfs-util: init at 6b4d6f2f4f5d429d011ba3133de8fee75b27584a
Date: Thu, 02 Jun 2016 00:12:09 +0000
Message-ID: <15914.patch.e179d225cfcb@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/e179d225cfcba4fd0ec998d874996fac8ff447cd
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index c6cb6f888b57..ab74fdc8a374 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2406,6 +2406,14 @@ let
     sha256 = "07z4is00ridjp8c6cn68lkg1fz6ksj1q7f26g7ir7qx8mx10fj72";
   };
 
+  go-ipfs-util = buildFromGitHub rec {
+    rev    = "6b4d6f2f4f5d429d011ba3133de8fee75b27584a";
+    owner  = "ipfs";
+    repo   = "go-ipfs-util";
+    sha256 = "0dcrzd7xf8h3516q43v0pkkz97x6kfz3b7cpcy49h2abqsqicyz8";
+    propagatedBuildInputs = [ go-base58 go-multihash ];
+  };
+
   stump = buildFromGitHub rec {
     rev    = "bdc01b1f13fc5bed17ffbf4e0ed7ea17fd220ee6";
     owner  = "whyrusleeping";
