From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdeApplications.print-manager: disable format-security
Date: Thu, 14 Nov 2019 02:43:35 +0000
Message-ID: <73377.patch.a3513b14c93f@nixpkgs.nixlore.dev>
In-Reply-To: <73377@nixpkgs.nixlore.dev>
References: <73377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73377/commits/a3513b14c93ff00f3a691bb920d0e308bb086726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to unbreak unstable channel:

https://hydra.nixos.org/build/106714604/nixlog/1
---
 pkgs/applications/kde/print-manager.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/kde/print-manager.nix b/pkgs/applications/kde/print-manager.nix
index 8ace4562cbd7..4ce6d48fce5e 100644
--- a/pkgs/applications/kde/print-manager.nix
+++ b/pkgs/applications/kde/print-manager.nix
@@ -19,5 +19,9 @@ mkDerivation {
     kconfig kconfigwidgets kdbusaddons kiconthemes kcmutils knotifications
     kwidgetsaddons kitemviews kio kwindowsystem plasma-framework qtdeclarative
   ];
+
+  # /build/print-manager-19.08.2/libkcups/KIppRequest.cpp:192:65: error: format not a string literal and no format arguments [-Werror=format-security]
+  hardeningDisable = [ "format" ];
+
   outputs = [ "out" "dev" ];
 }
