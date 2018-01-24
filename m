From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenkey: init at 0.9
Date: Wed, 24 Jan 2018 00:23:41 +0000
Message-ID: <34167.rc163422595@nixpkgs.nixlore.dev>
In-Reply-To: <34167.rc163303905@nixpkgs.nixlore.dev>
References: <34167@nixpkgs.nixlore.dev> <34167.rc163303905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34167#discussion_r163422595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    pygtk
> +  ];
> +
> +  makeWrapperArgs = [
> +    "--set LD_LIBRARY_PATH ${libX11}/lib:${libXtst}/lib"

You would create `paths.patch`

```patch
--- a/Screenkey/xlib.py
+++ b/Screenkey/xlib.py
@@ -6,7 +6,7 @@
 from ctypes import *
 
 ## base X11
-libX11 = CDLL('libX11.so.6')
+libX11 = CDLL('@libX11@/lib/libX11.so.6')
 
 # types
 Atom = c_ulong
@@ -278,7 +278,7 @@
 
 
 ## record extensions
-libXtst = CDLL('libXtst.so.6')
+libXtst = CDLL('@libXtst@/lib/libXtst.so.6')
 
 # types
 XPointer = String

```

Then you would add 

```nix
{
patches = [
  (substituteAll {
    src = ./paths.patch;
    inherit libX11 libXtst;
  })
];
}
```
