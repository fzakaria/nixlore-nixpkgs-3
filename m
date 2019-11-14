From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meson builds failing on i686-linux
Date: Thu, 14 Nov 2019 21:02:43 +0000
Message-ID: <73417.c554077964@nixpkgs.nixlore.dev>
In-Reply-To: <73417@nixpkgs.nixlore.dev>
References: <73417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73417#issuecomment-554077964
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the following to Meson

```patch
diff --git a/mesonbuild/environment.py b/mesonbuild/environment.py
index dc8f099b..66a30754 100644
--- a/mesonbuild/environment.py
+++ b/mesonbuild/environment.py
@@ -678,6 +678,7 @@ class Environment:
 
             try:
                 p, out, err = Popen_safe(compiler + [arg])
+                print('::::::::::::', compiler, [arg], '++++', out, err)
             except OSError as e:
                 popen_exceptions[' '.join(compiler + [arg])] = e
                 continue
```

revealed

```
:::::::::::: ['/nix/store/38rh09iclvs97fisbgy8fg6wxr33ijr1-gcc-wrapper-8.3.0/bin/cc'] [''] ++++  gcc: error: : No such file or directory
```

The error pointed me to [`_handle_exceptions`](https://github.com/mesonbuild/meson/blob/07389e23bc225adb9f9462e2fec1272ee24062e9/mesonbuild/environment.py#L729) method and the empty argument to:

https://github.com/mesonbuild/meson/blob/07389e23bc225adb9f9462e2fec1272ee24062e9/mesonbuild/environment.py#L862-L864

The hash contains `icl` so it matches some obscure compiler!
