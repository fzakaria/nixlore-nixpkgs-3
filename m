From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The state of Emacs
Date: Wed, 13 Jun 2018 20:19:08 +0000
Message-ID: <11503.c397072014@nixpkgs.nixlore.dev>
In-Reply-To: <11503@nixpkgs.nixlore.dev>
References: <11503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11503#issuecomment-397072014
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I override `emacsPackagesNg` to add this:

```
    pdf-tools = lib.overrideDerivation super.pdf-tools (attrs: {
      src = fetchFromGitHub {
        owner = "politza";
        repo = "pdf-tools";
        rev = "60d12ce15220d594e8eb95f4d072e2710cddefe0";
        sha256 = "1s8zphbd7k1ifdlisy894cg4mrkiq1rl2qk8x10njp1i596hz1fm";
        # date = 2018-04-29T18:31:04+02:00;
      };
    });
```

And then I build the helper tool using this overlay:

```
self: super: {

pdf-tools-server = with self; super.stdenv.mkDerivation rec {
  pname = "emacs-pdf-tools-server";
  version = "0.80";
  name = "${pname}-${version}";

  src = super.fetchFromGitHub {
    owner = "politza";
    repo = "pdf-tools";
    rev = "60d12ce15220d594e8eb95f4d072e2710cddefe0";
    sha256 = "1s8zphbd7k1ifdlisy894cg4mrkiq1rl2qk8x10njp1i596hz1fm";
    # date = 2018-04-29T18:31:04+02:00;
  };

  buildInputs = [
    clang gnumake automake autoconf pkgconfig libpng zlib poppler
  ];

  patches = [ ./emacs/patches/pdf-tools.patch ];

  preConfigure = ''
    cd server
    ./autogen.sh
  '';

  installPhase = ''
    echo hello
    mkdir -p $out/bin
    cp -p epdfinfo $out/bin
  '';

  meta = with stdenv.lib; {
    homepage = https://github.com/politza/pdf-tools;
    description = "Emacs support library for PDF files";
    maintainers = with maintainers; [ jwiegley ];
    license = licenses.gpl3;
    platforms = platforms.unix;
  };
};

}
```

Which needs this patch:

```
diff --git a/server/poppler-hack.cc b/server/poppler-hack.cc
index 427f9df..ca92716 100644
--- a/server/poppler-hack.cc
+++ b/server/poppler-hack.cc
@@ -54,7 +54,7 @@ GType poppler_annot_markup_get_type (void) G_GNUC_CONST;
   // This function does not modify its argument s, but for
   // compatibility reasons (e.g. getLength in GooString.h before 2015)
   // with older poppler code, it can't be declared as such.
-  char *_xpoppler_goo_string_to_utf8(/* const */ GooString *s)
+  char *_xpoppler_goo_string_to_utf8(const GooString *s)
   {
     char *result;
 
@@ -88,7 +88,7 @@ GType poppler_annot_markup_get_type (void) G_GNUC_CONST;
   // Set the rectangle of an annotation.  It was first added in v0.26.
   void xpoppler_annot_set_rectangle (PopplerAnnot *a, PopplerRectangle *rectangle)
   {
-    GooString *state = (GooString*) a->annot->getAppearState ();
+    const GooString *state = (GooString*) a->annot->getAppearState ();
     char *ustate = _xpoppler_goo_string_to_utf8 (state);
 
     a->annot->setRect (rectangle->x1, rectangle->y1,
```
