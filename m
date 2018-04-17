From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minimal installer: support cloud-init
Date: Tue, 17 Apr 2018 21:24:55 +0000
Message-ID: <39088.patch.dbaaa8e5f0e5@nixpkgs.nixlore.dev>
In-Reply-To: <39088@nixpkgs.nixlore.dev>
References: <39088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39088/commits/dbaaa8e5f0e5a4e729e3e9a951ba9729df250bdb
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/cd-dvd/installation-cd-minimal.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
index 7ec55f159d0e..ddad6ab20e5c 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix
@@ -7,4 +7,7 @@
   imports =
     [ ./installation-cd-base.nix
     ];
+
+  # Enable cloud-init so the image can also be used for cloud providers
+  services.cloud-init.enable = true;
 }
