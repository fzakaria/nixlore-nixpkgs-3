From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iptables: CVE-2019-11360 (release-19.03)
Date: Wed, 31 Jul 2019 14:27:51 +0000
Message-ID: <65662.patch.86b9a2f8c59b@nixpkgs.nixlore.dev>
In-Reply-To: <65662@nixpkgs.nixlore.dev>
References: <65662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65662/commits/86b9a2f8c59bacc4e6369167bede8947a589d4c6
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #65647
---
 pkgs/os-specific/linux/iptables/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/os-specific/linux/iptables/default.nix b/pkgs/os-specific/linux/iptables/default.nix
index ff6ce3b4889d..fcb573bef835 100644
--- a/pkgs/os-specific/linux/iptables/default.nix
+++ b/pkgs/os-specific/linux/iptables/default.nix
@@ -36,6 +36,11 @@ stdenv.mkDerivation rec {
       url = "https://git.netfilter.org/iptables/patch/?id=2908eda10bf9fc81119d4f3ad672c67918ab5955";
       sha256 = "1dci4c8b7gcdrf77l2aicrcwlbp320xjz76fhavams0b4kgs6yr3";
     })
+    (fetchpatch {
+      url = "https://git.netfilter.org/iptables/patch/iptables/xshared.c?id=2ae1099a42e6a0f06de305ca13a842ac83d4683e";
+      name = "CVE-2019-11360.patch";
+      sha256 = "0ssk2ad5lfb1ifa6jgk76s4mm68hdkz7g8bjmdzi2yv3l06lf2dp";
+    })
   ];
 
   nativeBuildInputs = [ bison flex pkgconfig pruneLibtoolFiles ];
