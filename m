From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] musl: add patch for CVE-2026-107891
Date: Thu, 24 Dec 2026 09:07:40 +0000
Message-ID: <606823.patch.e203771513c2@nixpkgs.nixlore.dev>
In-Reply-To: <606823@nixpkgs.nixlore.dev>
References: <606823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606823/commits/e203771513c2a685159f7b89fed85327290f783b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224090740.foKnoUaAxRG3ceTovS7mwohmbgKsdGRaFBnvfhe-3Fo@z>

https://www.openwall.com/lists/musl/2026/10/21/1
---
 pkgs/by-name/mu/musl/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 456156c8cce5..b6a43c61b5ee 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -99,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://www.openwall.com/lists/musl/2026/10/21/1/1";
       hash = "sha256-DPAJCrQz6PntCK4DoMk6/1V8HT40cmD2KmGhAoH1Mzs=";
     })
+    (fetchurl {
+      name = "CVE-2026-107891.patch";
+      url = "https://www.openwall.com/lists/musl/2026/12/29/1/1";
+      hash = "sha256-R+tlrRn7R5kbq9GFuIXOLH2qvvetnTx9R4nF3nFTl/0=";
+    })
   ];
 
   env = {
