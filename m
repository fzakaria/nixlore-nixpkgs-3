From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kwin: backport patch recommended by upstream
Date: Wed, 16 Dec 2026 08:34:14 +0000
Message-ID: <603105.patch.ac20e31ee53a@nixpkgs.nixlore.dev>
In-Reply-To: <603105@nixpkgs.nixlore.dev>
References: <603105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603105/commits/ac20e31ee53a886cfff58fd3c6882b0d9a6f864c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 68820cfbcad9c32e059643171575325c847c5498)
---
 pkgs/kde/plasma/kwin/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/kde/plasma/kwin/default.nix b/pkgs/kde/plasma/kwin/default.nix
index a4c672405987..db5a23e650a1 100644
--- a/pkgs/kde/plasma/kwin/default.nix
+++ b/pkgs/kde/plasma/kwin/default.nix
@@ -18,6 +18,7 @@
   lcms2,
   pipewire,
   python3,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "kwin";
@@ -26,6 +27,12 @@ mkKdeDerivation {
     ./0003-plugins-qpa-allow-using-nixos-wrapper.patch
     ./0001-NixOS-Unwrap-executable-name-for-.desktop-search.patch
     ./plasma-setup-xwayland-path.patch
+
+    # backport screencast fix recommended by upstream
+    (fetchpatch {
+      url = "https://invent.kde.org/plasma/kwin/-/commit/610e4f3b0fa4c97838f28c981321e8ec2068aef2.diff";
+      hash = "sha256-HkgFj8WLkEfzXfNrdNPabHVSWpeh38pGupHiDLnbYF4=";
+    })
   ];
 
   postPatch = ''
