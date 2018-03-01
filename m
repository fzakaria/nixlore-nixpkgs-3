From: "Shea Levy" <shea@shealevy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] systemd: Fix references to /usr/bin in cross-compilation
Date: Thu, 01 Mar 2018 20:02:46 +0000
Message-ID: <36187.patch.a486cb1af61d@nixpkgs.nixlore.dev>
In-Reply-To: <36187@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187/commits/a486cb1af61dd88579de254637ecd4b4d3fc3173
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index df51284689e2..915613cb0d2d 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -82,6 +82,12 @@ in
 
       "-Dsysvinit-path="
       "-Dsysvrcnd-path="
+
+      "-Dkill-path=${coreutils}/bin/kill"
+      "-Dkmod-path=${kmod}/bin/kmod"
+      "-Dsulogin-path=${utillinux}/bin/sulogin"
+      "-Dmount-path=${utillinux}/bin/mount"
+      "-Dumount-path=${utillinux}/bin/umount"
       ];
 
     preConfigure =
