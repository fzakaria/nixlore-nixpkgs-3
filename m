From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] darwin: fixup eval
Date: Sun, 08 Apr 2018 23:55:39 +0000
Message-ID: <38624.patch.1371f23061ce@nixpkgs.nixlore.dev>
In-Reply-To: <38624@nixpkgs.nixlore.dev>
References: <38624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38624/commits/1371f23061cea01de4d8159c477644ed0f3966e3
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/darwin-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 164c981da040..721619448f6b 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -85,5 +85,5 @@ in
   # sign some things that need signatures to work
   gdb = codesign pkgs.gdb;
   lldb = codesign pkgs.lldb;
-  dtrace = codesign pkgs.dtrace-xcode;
+  dtrace = codesign apple-source-releases.dtrace-xcode;
 })
