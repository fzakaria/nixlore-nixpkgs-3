From: "Marek Mahut" <marek.mahut@satoshilabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] soundtouch: CVE-2018-14044 and CVE-2018-14045
Date: Fri, 05 Jul 2019 20:41:02 +0000
Message-ID: <64354.patch.637963c17ead@nixpkgs.nixlore.dev>
In-Reply-To: <64354@nixpkgs.nixlore.dev>
References: <64354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64354/commits/637963c17ead6d433a3f716e2cf809327e2ad204
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue https://gitlab.com/soundtouch/soundtouch/issues/7
---
 pkgs/development/libraries/soundtouch/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/soundtouch/default.nix b/pkgs/development/libraries/soundtouch/default.nix
index 2e2761132c1a..f7f0bfc62c40 100644
--- a/pkgs/development/libraries/soundtouch/default.nix
+++ b/pkgs/development/libraries/soundtouch/default.nix
@@ -14,6 +14,11 @@ stdenv.mkDerivation rec {
       name = "CVE-2018-1000223.patch";
       sha256 = "1ji8xrc3qyp9jdycrdv9bwpfpgw63nnd7xwl32sjwbf8v80xpdkp";
     })
+    (fetchpatch {
+      url = "https://gitlab.com/soundtouch/soundtouch/commit/107f2c5d201a4dfea1b7f15c5957ff2ac9e5f260.patch";
+      name = "CVE-2018-14044-CVE-2018-14045.patch";
+      sha256 = "0cfsf527fdbj8vd306d6ijvgsfp81dbkyaq5g2z7pk351qkqd0dw";
+    })
   ];
 
   buildInputs = [ autoconf automake libtool ];
