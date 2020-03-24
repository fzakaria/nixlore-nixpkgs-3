From: =?utf-8?q?Pawe=C5=82_Lasek?= <pawel.lasek@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zoneminder: path fix p2
Date: Tue, 24 Mar 2020 03:54:54 +0000
Message-ID: <83261.patch.686701495549@nixpkgs.nixlore.dev>
In-Reply-To: <83261@nixpkgs.nixlore.dev>
References: <83261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83261/commits/68670149554904965c4856c990ca5def48c15c8f
X-GitHub-Login: unya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrong file name in patching script, was Event.pm.in, should be Event.pm
---
 pkgs/servers/zoneminder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/zoneminder/default.nix b/pkgs/servers/zoneminder/default.nix
index e7d21cd4f514..83a7e8d6e6bd 100644
--- a/pkgs/servers/zoneminder/default.nix
+++ b/pkgs/servers/zoneminder/default.nix
@@ -116,7 +116,7 @@ in stdenv.mkDerivation rec {
     for f in misc/*.policy.in \
              scripts/*.pl* \
              scripts/ZoneMinder/lib/ZoneMinder/Memory.pm.in \
-             scripts/ZoneMinder/lib/ZoneMinder/Event.pm.in; do
+             scripts/ZoneMinder/lib/ZoneMinder/Event.pm; do
       substituteInPlace $f \
         --replace '/usr/bin/perl' '${perlBin}' \
         --replace '/bin:/usr/bin' "$out/bin:${lib.makeBinPath [ coreutils procps psmisc ]}"
