From: "justinwoo" <moomoowoo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add polybarFull to all-packages
Date: Sun, 16 Jun 2019 09:40:33 +0000
Message-ID: <63193.patch.d99a284fd62b@nixpkgs.nixlore.dev>
In-Reply-To: <63193@nixpkgs.nixlore.dev>
References: <63193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63193/commits/d99a284fd62b14188b8806fad490ca7d10dbbff1
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c437ee3fd42c..44227b90a116 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19310,6 +19310,17 @@ in
 
   polybar = callPackage ../applications/misc/polybar { };
 
+  polybarFull = callPackage ../applications/misc/polybar {
+    alsaSupport = true;
+    githubSupport = true;
+    mpdSupport = true;
+    pulseSupport  = true;
+    iwSupport = true;
+    nlSupport = true;
+    i3Support = true;
+    i3GapsSupport = true;
+  };
+
   ptex = callPackage ../development/libraries/ptex {};
 
   qtcurve = libsForQt5.callPackage ../misc/themes/qtcurve {};
