From: "Bryan Gardiner" <bog@khumba.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] claws-mail: fix conflict with shared_mime_info link
Date: Wed, 30 Sep 2015 16:58:55 +0000
Message-ID: <10157.patch.5cd23737fea9@nixpkgs.nixlore.dev>
In-Reply-To: <10157@nixpkgs.nixlore.dev>
References: <10157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10157/commits/5cd23737fea9f0962f6823c811442a0db1abc739
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #10156.
---
 pkgs/applications/networking/mailreaders/claws-mail/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
index e98f59d3ed91..f226ff16a1c9 100644
--- a/pkgs/applications/networking/mailreaders/claws-mail/default.nix
+++ b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation {
     license = licenses.gpl3;
     platforms = platforms.linux;
     maintainers = [ maintainers.khumba ];
+    priority = 10;  # Resolve the conflict with the share/mime link we create.
   };
 
   src = fetchurl {
