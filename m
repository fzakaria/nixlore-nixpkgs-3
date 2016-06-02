From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/29] goPackages.gx-go: init at fec2c1aeb76a08e2c77609190547c13b1438a372
Date: Thu, 02 Jun 2016 00:12:16 +0000
Message-ID: <15914.patch.9cc54711af71@nixpkgs.nixlore.dev>
In-Reply-To: <15914@nixpkgs.nixlore.dev>
References: <15914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15914/commits/9cc54711af7194a9cd85f43bbef55ab870a9e3e3
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/go-packages.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index 39ee2613ba82..0f6682b80414 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2452,6 +2452,16 @@ let
     sha256 = "1c0fipl4rsh0v5liq1ska1dl83v3llab4k6lm8mvrx9c4dyp71ly";
   };
 
+  gx-go = buildFromGitHub {
+    rev    = "fec2c1aeb76a08e2c77609190547c13b1438a372";
+    owner  = "whyrusleeping";
+    repo   = "gx-go";
+    sha256 = "0kpf8rh41yg6rrq6w1556hnq0f7l8nv5j0rpqmcgvdnkg8fxrymv";
+    propagatedBuildInputs = [
+      cli-go fs gx stump
+    ];
+  };
+
   gx = buildFromGitHub rec {
     rev    = "v${version}";
     version = "0.7.0";
