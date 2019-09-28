From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use only pname instead of name attr
Date: Sat, 28 Sep 2019 16:05:49 +0000
Message-ID: <69866.patch.a4487e81c7cf@nixpkgs.nixlore.dev>
In-Reply-To: <69866@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866/commits/a4487e81c7cf817cc72a21728f21ec65b40d2885
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/hasmail/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
index 05d869e33496..2e2042d8b073 100644
--- a/pkgs/applications/networking/mailreaders/hasmail/default.nix
+++ b/pkgs/applications/networking/mailreaders/hasmail/default.nix
@@ -9,9 +9,8 @@
 }:
 
 buildGoModule rec {
-  pname = "hasmail";
+  pname = "hasmail-unstable";
   version = "2019-08-24";
-  name = "${pname}-${version}-unstable";
 
   src = fetchFromGitHub {
     owner = "jonhoo";
