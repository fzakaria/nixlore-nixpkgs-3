From: "Michael Peyton Jones" <me@michaelpj.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] plasma5: include desktop-file-utils
Date: Fri, 10 Aug 2018 10:13:58 +0000
Message-ID: <44866.patch.efafd73e7f3a@nixpkgs.nixlore.dev>
In-Reply-To: <44866@nixpkgs.nixlore.dev>
References: <44866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44866/commits/efafd73e7f3a59cb0ed863b6b263fbf6d280e8e0
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/plasma5.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/x11/desktop-managers/plasma5.nix b/nixos/modules/services/x11/desktop-managers/plasma5.nix
index 17733aa7e4f6..129c876abb51 100644
--- a/nixos/modules/services/x11/desktop-managers/plasma5.nix
+++ b/nixos/modules/services/x11/desktop-managers/plasma5.nix
@@ -162,6 +162,11 @@ in
 
           libsForQt56.phonon-backend-gstreamer
           libsForQt5.phonon-backend-gstreamer
+
+          # having these utilities on the path makes the system 
+          # path builder update mime entries
+          shared-mime-info
+          desktop-file-utils
         ]
 
         ++ lib.optionals cfg.enableQt4Support [ pkgs.phonon-backend-gstreamer ]
