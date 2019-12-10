From: "sternenseemann" <git@lukasepple.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] haskell-systemd: use correct version of network to fix the build
Date: Tue, 10 Dec 2019 09:58:59 +0000
Message-ID: <75429.patch.e449a21f19fb@nixpkgs.nixlore.dev>
In-Reply-To: <75429@nixpkgs.nixlore.dev>
References: <75429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75429/commits/e449a21f19fb963dde5a99c181cb3cb03e673577
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3c11205de737..ac064e971b73 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -394,6 +394,11 @@ self: super: {
   Random123 = dontCheck super.Random123;
   systemd = dontCheck super.systemd;
 
+  # use the correct version of network
+  systemd_2_2_0 = dontCheck (super.systemd_2_2_0.override {
+    network = self.network_3_1_1_1;
+  });
+
   # https://github.com/eli-frey/cmdtheline/issues/28
   cmdtheline = dontCheck super.cmdtheline;
 
