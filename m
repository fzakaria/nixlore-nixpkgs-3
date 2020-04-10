From: "Tom Sydney Kerckhove" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imapfilter: add SSLCAFILE make flag
Date: Fri, 10 Apr 2020 15:05:26 +0000
Message-ID: <84912.patch.f730c3a10219@nixpkgs.nixlore.dev>
In-Reply-To: <84912@nixpkgs.nixlore.dev>
References: <84912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84912/commits/f730c3a10219c561e56c906cd58e6a0b6fa0bc39
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes: https://github.com/NixOS/nixpkgs/issues/78304
See this upstream issue: https://github.com/lefcha/imapfilter/issues/201
---
 pkgs/applications/networking/mailreaders/imapfilter.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/imapfilter.nix b/pkgs/applications/networking/mailreaders/imapfilter.nix
index 38e4bf5d7105..8342e42bd447 100644
--- a/pkgs/applications/networking/mailreaders/imapfilter.nix
+++ b/pkgs/applications/networking/mailreaders/imapfilter.nix
@@ -10,8 +10,11 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "0f65sg6hhv6778fxwsz4hvarbm97dsb8jj0mg7a9qs273r35pqck";
   };
+  makeFlags = [
+    "SSLCAFILE=/etc/ssl/certs/ca-bundle.crt"
+    "PREFIX=$(out)"
+  ];
 
-  makeFlagsArray = "PREFIX=$(out)";
   propagatedBuildInputs = [ openssl pcre lua ];
 
   meta = {
