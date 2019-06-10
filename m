From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] consul: 1.4.2 -> 1.5.1
Date: Mon, 10 Jun 2019 03:05:34 +0000
Message-ID: <62921.patch.e64e5827e211@nixpkgs.nixlore.dev>
In-Reply-To: <62921@nixpkgs.nixlore.dev>
References: <62921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62921/commits/e64e5827e211b8226d88f22bcd4f533d1fffff95
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs, read careful for security and compatibility:

* https://github.com/hashicorp/consul/blob/v1.5.1/CHANGELOG.md
* https://github.com/hashicorp/consul/blob/v1.5.0/CHANGELOG.md
  **CVE-2019-9900 and CVE-2019-9901**
* https://github.com/hashicorp/consul/blob/v1.4.5/CHANGELOG.md
* https://github.com/hashicorp/consul/blob/v1.4.4/CHANGELOG.md
  **CVE-2019-9764** (introduced in 1.4.3)
* https://github.com/hashicorp/consul/blob/v1.4.3/CHANGELOG.md
---
 pkgs/servers/consul/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/consul/default.nix b/pkgs/servers/consul/default.nix
index 7fc2f8779f60..5adea2bc384a 100644
--- a/pkgs/servers/consul/default.nix
+++ b/pkgs/servers/consul/default.nix
@@ -2,7 +2,7 @@
 
 buildGoPackage rec {
   name = "consul-${version}";
-  version = "1.4.2";
+  version = "1.5.1";
   rev = "v${version}";
 
   goPackagePath = "github.com/hashicorp/consul";
@@ -19,7 +19,7 @@ buildGoPackage rec {
     owner = "hashicorp";
     repo = "consul";
     inherit rev;
-    sha256 = "1nprl9kcb98ikcmk7safji3hl4kfacx0gnh05k8m4ysfz6mr7zri";
+    sha256 = "1rp07qlpclpw4qkim7rimlq582p0phyvln0y2kzah9bi0q209vl8";
   };
 
   preBuild = ''
