From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: mark as broken
Date: Sun, 13 Mar 2016 19:46:08 +0000
Message-ID: <13900.patch.3f43ff62ba18@nixpkgs.nixlore.dev>
In-Reply-To: <13900@nixpkgs.nixlore.dev>
References: <13900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13900/commits/3f43ff62ba18079093abd2b98f3a6f49b9c2bcaa
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails building and has no maintainer:

```
a2x: WARNING: --destination-dir option is only applicable to HTML based
outputs
a2x: ERROR: "xsltproc"  --stringparam callout.graphics 0 --stringparam
navig.graphics 0 --stringparam admon.textlabel 1 --stringparam
admon.graphics 0
"/nix/store/d9hjgj3yas4kfvazz5x2winrgcgmz8v4-asciidoc-8.6.9/etc/asciidoc/docbook-xsl/manpage.xsl"
"/tmp/nix-build-sway-git-2016-02-08.drv-0/sway-16e904634c65128610537bed7fcb16ac3bb45165/build/bin/sway.1.xml"
returned non-zero exit status 5
CMakeFiles/man.dir/build.make:61: recipe for target 'bin/sway.1' failed
```
---
 pkgs/applications/window-managers/sway/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index fa81971885a4..1a717515e6f0 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -36,5 +36,6 @@ stdenv.mkDerivation rec {
     license     = lib.licenses.mit;
     platforms   = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ];
+    broken      = true;
   };
 }
