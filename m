From: "Kai Wohlfahrt" <kai.wohlfahrt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nfs-utils: build svcgssd
Date: Thu, 19 Dec 2019 12:40:11 +0000
Message-ID: <75939.patch.935143ad84cb@nixpkgs.nixlore.dev>
In-Reply-To: <75939@nixpkgs.nixlore.dev>
References: <75939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75939/commits/935143ad84cbc61ddc069e98686bfd043e373a36
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Necessary for nfs server with kerberos auth
---
 pkgs/os-specific/linux/nfs-utils/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/nfs-utils/default.nix b/pkgs/os-specific/linux/nfs-utils/default.nix
index 3f53c0f58178..502d6479304f 100644
--- a/pkgs/os-specific/linux/nfs-utils/default.nix
+++ b/pkgs/os-specific/linux/nfs-utils/default.nix
@@ -39,6 +39,7 @@ stdenv.mkDerivation rec {
 
   configureFlags =
     [ "--enable-gss"
+      "--enable-svcgss"
       "--with-statedir=/var/lib/nfs"
       "--with-krb5=${lib.getLib kerberos}"
       "--with-systemd=${placeholder "out"}/etc/systemd/system"
