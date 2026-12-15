From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darwin.xcode: add 27.3
Date: Tue, 15 Dec 2026 15:59:41 +0000
Message-ID: <602829.patch.9317f4b6f629@nixpkgs.nixlore.dev>
In-Reply-To: <602829@nixpkgs.nixlore.dev>
References: <602829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602829/commits/9317f4b6f62945489b1a05582747eaa81e61d5d7
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 1 +
 pkgs/top-level/darwin-packages.nix        | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index e137c058134b..ff0b3c697c23 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -138,6 +138,7 @@ lib.makeExtensible (self: {
   xcode_27 = requireXcode "27" "sha256-k0YuMjPbP5Adnnx6KhQXGRi8kRLPpXJN+EUxpqYHwOE=";
   xcode_27_1 = requireXcode "27.1" "sha256-u+/q95LSsKNpUU+CxEi6+EwO6r/dCCXHbxRUOUnIfb4=";
   xcode_27_2 = requireXcode "27.2" "sha256-zs5OMdddog5+11qHlkkDMC7liJ4qllxmF4qiVy4zdf8=";
+  xcode_27_3 = requireXcode "27.3" "sha256-Ex7jDGJNItzzT5qcP0CjFV10LEM+Xi8T5Mc49MJpRzk=";
   xcode =
     self."xcode_${
       lib.replaceStrings [ "." ] [ "_" ] (
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 4a129f499800..5c7379fdc919 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -146,6 +146,7 @@ makeScopeWithSplicing' {
         xcode_27
         xcode_27_1
         xcode_27_2
+        xcode_27_3
         xcode
         requireXcode
         ;
