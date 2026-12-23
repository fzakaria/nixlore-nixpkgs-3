From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libx11: enableParallelBuilding = true
Date: Wed, 23 Dec 2026 21:30:07 +0000
Message-ID: <606648.patch.ff9710461460@nixpkgs.nixlore.dev>
In-Reply-To: <606648@nixpkgs.nixlore.dev>
References: <606648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606648/commits/ff9710461460f3090ee0f10e8ca40e935e7ef817
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built fine with 2 threads on an old 2-core machine, and with 40+ threads on a more modern one.
Shaves off 2-3 minutes on the former, ~1.5 minutes on the latter.
---
 pkgs/by-name/li/libx11/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libx11/package.nix b/pkgs/by-name/li/libx11/package.nix
index bba2cd52eac7..4f1023a575bc 100644
--- a/pkgs/by-name/li/libx11/package.nix
+++ b/pkgs/by-name/li/libx11/package.nix
@@ -50,6 +50,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin { CPP = "clang -E -"; };
 
+  enableParallelBuilding = true;
+
   postInstall = ''
     # Remove useless DocBook XML files.
     rm -r $out/share/doc
