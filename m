From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] App::St: no need for fixup anymore
Date: Thu, 17 May 2018 15:15:41 +0000
Message-ID: <40680.patch.a5c9b87d78cc@nixpkgs.nixlore.dev>
In-Reply-To: <40680@nixpkgs.nixlore.dev>
References: <40680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40680/commits/a5c9b87d78cc08354e5a3375a8acc4154d75f6b1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the fixup is the update 1.1.2 -> 1.1.4 is reverted.
---
 pkgs/top-level/perl-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4d06204ad394..8956f9806684 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -372,7 +372,6 @@ let self = _self // overrides; _self = with self; {
     };
     postInstall =
       ''
-        sed -e "1 s|\(.*\)|\1 -I $out/lib/perl5/site_perl|" -i $out/bin/st
         ($out/bin/st --help || true) | grep Usage
       '';
     meta = {
