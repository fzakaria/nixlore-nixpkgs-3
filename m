From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontconfig: don't enable Infinality unconditionally
Date: Wed, 26 Nov 2014 18:37:26 +0000
Message-ID: <5140.patch.c644d1e00186@nixpkgs.nixlore.dev>
In-Reply-To: <5140@nixpkgs.nixlore.dev>
References: <5140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5140/commits/c644d1e001860248a39575c8b71acacf1b876dfa
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The file conf.d/52-infinality.conf loads the upstream-default Infinality
settings unconditionally. We should not do this for two reasons:
1. We don't set the environment variables the FreeType part of
Infinality needs, so it's not actually activated! All the Infinality
fontconfig settings will do without the environment variables is
activate some font substitutions!
2. The settings in infinality/infinality.conf are intended to be
user-customizable. We should have a NixOS module for this, but that's
impossible if fontconfig forcibly loads the upstream default config.
---
 pkgs/development/libraries/fontconfig/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index 72906232eff9..0ea03e502aa9 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     cd "$out/etc/fonts" && tar xvf ${infinality_patch}
-    rm conf.d/{50-user,51-local}.conf
+    rm conf.d/{50-user,51-local,52-infinality}.conf
     "${libxslt}/bin/xsltproc" --stringparam fontDirectories "${fontbhttf}" \
       --stringparam fontconfig "$out" \
       --stringparam fontconfigConfigVersion "${configVersion}" \
