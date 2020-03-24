From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable swiftshader by default.
Date: Tue, 24 Mar 2020 21:50:20 +0000
Message-ID: <83304.c603523166@nixpkgs.nixlore.dev>
In-Reply-To: <83304@nixpkgs.nixlore.dev>
References: <83304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83304#issuecomment-603523166
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building just completed. The `.so` files are installed as expected:

```
Swiftshader files found; installing
'out/Release/swiftshader/libEGL.so' -> '/nix/store/f5jn1ks26absxldpzz571xbvqbvk77w6-chromium-unwrapped-80.0.3987.132/libexec/chromium/swiftshader/libEGL.so'
'out/Release/swiftshader/libGLESv2.so' -> '/nix/store/f5jn1ks26absxldpzz571xbvqbvk77w6-chromium-unwrapped-80.0.3987.132/libexec/chromium/swiftshader/libGLESv2.so'
```

As expected, the package is slightly larger (5 MB):

```
$ nix path-info --human-readable -S /nix/store/4fzd30p6mfcmknns20q9qnmgc83psmdx-chromium-80.0.3987.132 /nix/store/b3b9xa5m33800c3hmkn4r9qj2z6j78h7-chromium-80.0.3987.132/bin/chromium
/nix/store/4fzd30p6mfcmknns20q9qnmgc83psmdx-chromium-80.0.3987.132	 635.8M
/nix/store/b3b9xa5m33800c3hmkn4r9qj2z6j78h7-chromium-80.0.3987.132	 640.8M

# ls -lh /nix/store/f5jn1ks26absxldpzz571xbvqbvk77w6-chromium-unwrapped-80.0.3987.132/libexec/chromium/swiftshader/
total 5.1M
-r-xr-xr-x 1 root root 414K Jan  1  1970 libEGL.so
-r-xr-xr-x 1 root root 4.6M Jan  1  1970 libGLESv2.so
```

> Could you also test if it works as expected?

@primeos Yes.

It works:

Launching with `/nix/store/b3b9xa5m33800c3hmkn4r9qj2z6j78h7-chromium-80.0.3987.132/bin/chromium --user-data-dir=$HOME/tmp/chromium-testdir --disable-gpu`, I get

![image](https://user-images.githubusercontent.com/399535/77480100-5b1fac80-6e21-11ea-9335-0dd410ea9acc.png)

![image](https://user-images.githubusercontent.com/399535/77480194-8f936880-6e21-11ea-8114-20ee587d6248.png)

and webgl works but is slow (as Swiftshader software rendering is now in effect).

That is in contrast to current NixOS, where `--disable-gpu` gets us no webgl support at all:

![image](https://user-images.githubusercontent.com/399535/77480298-b8b3f900-6e21-11ea-8475-fe9fa14d44cb.png)

---

I've also checked that it works with full hardware acceleration as usual when `--disable-gpu` is not given.
