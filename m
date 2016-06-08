From: "rushmorem" <rushmore@webenchanter.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nomad: add package
Date: Wed, 08 Jun 2016 19:05:00 +0000
Message-ID: <16073.patch.a2612dc0f13e@nixpkgs.nixlore.dev>
In-Reply-To: <16073@nixpkgs.nixlore.dev>
References: <16073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16073/commits/a2612dc0f13eb995ed3c491b96c119e2de892248
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 pkgs/top-level/go-packages.nix  | 8 ++++++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3097ac832654..5162d1ec7649 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2610,6 +2610,8 @@ in
 
   noip = callPackage ../tools/networking/noip { };
 
+  nomad = goPackages.nomad.bin // { outputs = [ "bin" ]; };
+
   milu = callPackage ../applications/misc/milu { };
 
   mpack = callPackage ../tools/networking/mpack { };
diff --git a/pkgs/top-level/go-packages.nix b/pkgs/top-level/go-packages.nix
index ddaae38edbc7..95337accf6b4 100644
--- a/pkgs/top-level/go-packages.nix
+++ b/pkgs/top-level/go-packages.nix
@@ -2756,6 +2756,14 @@ let
     sha256 = "143sbpx0jdgf8f8ayv51x6l4jg6cnv6nps6n60qxhx4vd90s6mib";
   };
 
+  nomad = buildFromGitHub {
+    rev    = "v0.3.2";
+    owner  = "hashicorp";
+    repo   = "nomad";
+    sha256 = "1m2pdragpzrq0xbmnba039iiyhb16wirj3n1s52z5r8r0mr7drai";
+    subPackages = [ "." ];
+  };
+
   nsq = buildFromGitHub {
     rev = "v0.3.5";
     owner = "bitly";
