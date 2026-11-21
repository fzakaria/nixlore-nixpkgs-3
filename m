From: "Adam Pyle" <adam@pyle.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-container: reject --flake together with --system-path
Date: Sat, 21 Nov 2026 10:41:44 +0000
Message-ID: <591238.patch.5ae513bc998a@nixpkgs.nixlore.dev>
In-Reply-To: <591238@nixpkgs.nixlore.dev>
References: <591238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591238/commits/5ae513bc998a0368a93570dc3ddbbec511f6120c
X-GitHub-Login: pyle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ni/nixos-container/nixos-container.pl | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ni/nixos-container/nixos-container.pl b/pkgs/by-name/ni/nixos-container/nixos-container.pl
index 7f858cc86d7e..c0cd73296ab6 100755
--- a/pkgs/by-name/ni/nixos-container/nixos-container.pl
+++ b/pkgs/by-name/ni/nixos-container/nixos-container.pl
@@ -144,6 +144,11 @@ if (defined $configFile and defined $extraConfig) {
         "Please define one or the other, but not both";
 }
 
+if (defined $flake and defined $systemPath) {
+    die "--flake and --system-path are mutually incompatible. " .
+        "Please define one or the other, but not both";
+}
+
 if (defined $flake && $flake =~ /^(.*)#([^#"]+)$/) {
     $flake = $1;
     $flakeAttr = $2;
