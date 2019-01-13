From: "quinn" <6AA4FD@airmail.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] Nicotine-plus: reuse pname and remove extra syntax around version
Date: Sun, 13 Jan 2019 00:39:40 +0000
Message-ID: <53861.patch.080824e46580@nixpkgs.nixlore.dev>
In-Reply-To: <53861@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861/commits/080824e465809264415b0e952a1aa1da6d37169c
X-GitHub-Login: 6AA4FD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/nicotine-plus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/p2p/nicotine-plus/default.nix b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
index 53cb4f9c08e7..9848e631ad69 100644
--- a/pkgs/applications/networking/p2p/nicotine-plus/default.nix
+++ b/pkgs/applications/networking/p2p/nicotine-plus/default.nix
@@ -6,8 +6,8 @@ python2Packages.buildPythonApplication rec {
 
   src = fetchFromGitHub {
     owner = "Nicotine-Plus";
-    repo = "nicotine-plus";
-    rev = "${version}";
+    repo = pname;
+    rev = version;
     sha256 = "11j2qm67sszfqq730czsr2zmpgkghsb50556ax1vlpm7rw3gm33c";
   };
 
