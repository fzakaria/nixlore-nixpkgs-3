From: "Tuomas Tynkkynen" <tuomas@tuxera.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 020/100] urbit: Fix build
Date: Tue, 16 Aug 2016 22:19:04 +0000
Message-ID: <17783.patch.159d38703189@nixpkgs.nixlore.dev>
In-Reply-To: <17783@nixpkgs.nixlore.dev>
References: <17783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17783/commits/159d3870318943f7e19685e2ea69df6297c18c29
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adf471c83c7dae7620493a6e51f6c034f1468d44)
---
 pkgs/misc/urbit/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index a3a58d8eccfd..c1dcda54a62d 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -18,6 +18,9 @@ stdenv.mkDerivation rec {
     ncurses perl zlib python
   ];
 
+  # uses 'readdir_r' deprecated by glibc 2.24
+  NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   configurePhase = ''
     :
   '';
