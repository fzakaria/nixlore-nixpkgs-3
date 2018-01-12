From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mblaze: fix darwin build
Date: Fri, 12 Jan 2018 20:17:21 +0000
Message-ID: <33802.patch.a35a8d603396@nixpkgs.nixlore.dev>
In-Reply-To: <33802@nixpkgs.nixlore.dev>
References: <33802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33802/commits/a35a8d603396b93e7091a93063c14797c9e36045
X-GitHub-Login: axgfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/mblaze/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
index 30c392b55e48..6cfac41676cc 100644
--- a/pkgs/applications/networking/mailreaders/mblaze/default.nix
+++ b/pkgs/applications/networking/mailreaders/mblaze/default.nix
@@ -1,9 +1,11 @@
-{ stdenv, fetchFromGitHub }:
+{ stdenv, fetchFromGitHub, libiconv }:
 
 stdenv.mkDerivation rec {
   name = "mblaze-${version}";
   version = "0.3";
 
+  buildInputs = stdenv.lib.optionals stdenv.isDarwin [ libiconv ];
+
   src = fetchFromGitHub {
     owner = "chneukirchen";
     repo = "mblaze";
