From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] musl: add patch for OVE-20261229-0001
Date: Thu, 24 Dec 2026 09:07:32 +0000
Message-ID: <606823.patch.8c2eda22f3ef@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/8c2eda22f3ef9d508a0567e9e47edd334710c4d1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/musl/2026/12/30/1
---
 pkgs/by-name/mu/musl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index b6a43c61b5ee..4825ee2bf0aa 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -104,6 +104,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://www.openwall.com/lists/musl/2026/12/29/1/1";
       hash = "sha256-R+tlrRn7R5kbq9GFuIXOLH2qvvetnTx9R4nF3nFTl/0=";
     })
+    (fetchurl {
+      name = "OVE-20261229-0001.patch";
+      url = "https://www.openwall.com/lists/musl/2026/12/30/1/1";
+      hash = "sha256-9EvT/Z/NRl3ZBytKZi0ZAdmjJcAqqB240VMtI5bDsgQ=";
+    })
   ];
 
   env = {
