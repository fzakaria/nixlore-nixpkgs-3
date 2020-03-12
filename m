From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: disable i686 iso_minimal
Date: Thu, 12 Mar 2020 20:51:54 +0000
Message-ID: <82436.patch.b60ff8b8b54e@nixpkgs.nixlore.dev>
In-Reply-To: <82436@nixpkgs.nixlore.dev>
References: <82436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82436/commits/b60ff8b8b54e178eac728d2185e85e3f8ef0f2cc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is blocking the channel.
---
 nixos/release-combined.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 9377a931a75e..efbe3355af23 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -48,7 +48,8 @@ in rec {
       "nixos.channel"
       "nixos.dummy.x86_64-linux"
       "nixos.iso_minimal.aarch64-linux"
-      "nixos.iso_minimal.i686-linux"
+      # https://github.com/NixOS/nixpkgs/issues/82435
+      # "nixos.iso_minimal.i686-linux"
       "nixos.iso_minimal.x86_64-linux"
       "nixos.iso_plasma5.x86_64-linux"
       "nixos.manual.x86_64-linux"
