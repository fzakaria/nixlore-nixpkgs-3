From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove an extraneous `$out`
Date: Fri, 12 Oct 2018 18:01:45 +0000
Message-ID: <48278.patch.b9ec5c34411e@nixpkgs.nixlore.dev>
In-Reply-To: <48278@nixpkgs.nixlore.dev>
References: <48278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48278/commits/b9ec5c34411eccb25b0b01957c0a47a40b781b8b
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/misc/avr/gcc/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/misc/avr/gcc/wrapper.nix b/pkgs/development/misc/avr/gcc/wrapper.nix
index 20eb704bec31..ab4e60061b8e 100644
--- a/pkgs/development/misc/avr/gcc/wrapper.nix
+++ b/pkgs/development/misc/avr/gcc/wrapper.nix
@@ -6,7 +6,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ avrgcc-unwrapped avrlibc ];
   buildCommand = ''
-    mkdir -p $out/bin $out
+    mkdir -p $out/bin
     for exe in gcc g++; do
       makeWrapper "${avrgcc-unwrapped}/bin/avr-$exe" "$out/bin/avr-$exe" --add-flags "-B${avrlibc}/avr/lib -isystem ${avrlibc}/avr/include"
     done
