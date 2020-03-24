From: =?utf-8?q?Pawe=C5=82_Lasek?= <pawel.lasek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zoneminder: Path Fix
Date: Tue, 24 Mar 2020 03:54:53 +0000
Message-ID: <83261.patch.216585da97ac@nixpkgs.nixlore.dev>
In-Reply-To: <83261@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261/commits/216585da97ac56e7fe7269ee025bc64d39fa8772
X-GitHub-Login: unya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Event.pm calls /bin/rm by absolute path which was not patched by nixpkgs, due to that zoneminder installs using nixos would not delete events, whether from server or zmaudit.pl
---
 pkgs/servers/zoneminder/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
index 93f22e77f870..e7d21cd4f514 100644
--- a/pkgs/servers/zoneminder/default.nix
+++ b/pkgs/servers/zoneminder/default.nix
@@ -115,7 +115,8 @@ in stdenv.mkDerivation rec {
 
     for f in misc/*.policy.in \
              scripts/*.pl* \
-             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in ; do
+             scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in \
+             scripts/ZoneMinder/lib/ZoneMinder/Event.pm.in; do
       substituteInPlace $f \
         --replace '/usr/bin/perl' '${perlBin}' \
         --replace '/bin:/usr/bin' "$out/bin:${lib.makeBinPath [ coreutils procps psmisc ]}"
