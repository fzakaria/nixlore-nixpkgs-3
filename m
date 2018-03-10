From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current trunk 3ab34a0 doesn't build due to gusb
Date: Sat, 10 Mar 2018 11:39:17 +0000
Message-ID: <36741.c372023425@nixpkgs.nixlore.dev>
In-Reply-To: <36741@nixpkgs.nixlore.dev>
References: <36741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36741#issuecomment-372023425
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails on Hydra too as seen in https://hydra.nixos.org/build/70806569/nixlog/1 (and for me locally as well). Looks like something to do with recent gtk-doc update in eb0368554661385ae470e245e50bd0bc10693bf0 Got it building with:

```diff
diff --git a/pkgs/development/tools/documentation/gtk-doc/default.nix b/pkgs/development/tools/documentation/gtk-doc/default.nix
index 6e7b45b97f6..e8363f8425a 100644
--- a/pkgs/development/tools/documentation/gtk-doc/default.nix
+++ b/pkgs/development/tools/documentation/gtk-doc/default.nix
@@ -18,8 +18,9 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs =
-   [ pkgconfig perl python libxml2Python libxslt docbook_xml_dtd_43 docbook_xsl
-     gnome-doc-utils dblatex gettext which itstool
+   [ pkgconfig perl (python.withPackages(ps: [ ps.six ])) libxml2Python libxslt
+     docbook_xml_dtd_43 docbook_xsl gnome-doc-utils dblatex gettext which
+     itstool
    ];
 
   configureFlags = "--disable-scrollkeeper";
```

but as I don't know much about Python-related stuff I'm not sure if that's the right way of fixing this.
