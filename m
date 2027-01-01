From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: 0-unstable-2026-12-10 -> 0-unstable-2026-12-21
Date: Fri, 01 Jan 2027 21:50:02 +0000
Message-ID: <606049.c8291756539@nixpkgs.nixlore.dev>
In-Reply-To: <606049@nixpkgs.nixlore.dev>
References: <606049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606049#issuecomment-8291756539
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `cairo-sys-rs` does not build on macOS:

```
  cargo:warning=cairo/src/cairo-image-source.c:89:33: error: incompatible pointer types passing 'pixman_image_t **' (aka 'union pixman_image **') to parameter of type 'void **' [-Wincompatible-pointer-types]
  cargo:warning=   89 |         if (_cairo_atomic_ptr_cmpxchg (&__pixman_transparent_image,
  cargo:warning=      |                                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~
  cargo:warning=cairo/src/cairo-atomic-private.h:435:89: note: expanded from macro '_cairo_atomic_ptr_cmpxchg'
  cargo:warning=  435 | #define _cairo_atomic_ptr_cmpxchg(x, oldv, newv) (_cairo_atomic_ptr_cmpxchg_return_old (x, oldv, newv) == oldv)
  cargo:warning=      |                                                                                         ^
  cargo:warning=cairo/src/cairo-atomic-private.h:370:104: note: expanded from macro '_cairo_atomic_ptr_cmpxchg_return_old'
  cargo:warning=  370 | #define _cairo_atomic_ptr_cmpxchg_return_old(x, oldv, newv) _cairo_atomic_ptr_cmpxchg_return_old_impl (x, oldv, newv)
  cargo:warning=      |                                                                                                        ^
  cargo:warning=cairo/src/cairo-atomic-private.h:367:51: note: passing argument to parameter 'x' here
  cargo:warning=  367 | _cairo_atomic_ptr_cmpxchg_return_old_impl (void **x, void *oldv, void *newv);
  cargo:warning=      |                                                   ^
  cargo:warning=cairo/src/cairo-image-source.c:121:33: error: incompatible pointer types passing 'pixman_image_t **' (aka 'union pixman_image **') to parameter of type 'void **' [-Wincompatible-pointer-types]
  cargo:warning=  121 |         if (_cairo_atomic_ptr_cmpxchg (&__pixman_black_image,
  cargo:warning=      |                                        ^~~~~~~~~~~~~~~~~~~~~
  cargo:warning=cairo/src/cairo-atomic-private.h:435:89: note: expanded from macro '_cairo_atomic_ptr_cmpxchg'
  cargo:warning=  435 | #define _cairo_atomic_ptr_cmpxchg(x, oldv, newv) (_cairo_atomic_ptr_cmpxchg_return_old (x, oldv, newv) == oldv)
  cargo:warning=      |                                                                                         ^
  cargo:warning=cairo/src/cairo-atomic-private.h:370:104: note: expanded from macro '_cairo_atomic_ptr_cmpxchg_return_old'
  cargo:warning=  370 | #define _cairo_atomic_ptr_cmpxchg_return_old(x, oldv, newv) _cairo_atomic_ptr_cmpxchg_return_old_impl (x, oldv, newv)
  cargo:warning=      |                                                                                                        ^
  cargo:warning=cairo/src/cairo-atomic-private.h:367:51: note: passing argument to parameter 'x' here
  cargo:warning=  367 | _cairo_atomic_ptr_cmpxchg_return_old_impl (void **x, void *oldv, void *newv);
  cargo:warning=      |                                                   ^
  cargo:warning=cairo/src/cairo-image-source.c:153:33: error: incompatible pointer types passing 'pixman_image_t **' (aka 'union pixman_image **') to parameter of type 'void **' [-Wincompatible-pointer-types]
  cargo:warning=  153 |         if (_cairo_atomic_ptr_cmpxchg (&__pixman_white_image,
  cargo:warning=      |                                        ^~~~~~~~~~~~~~~~~~~~~
  cargo:warning=cairo/src/cairo-atomic-private.h:435:89: note: expanded from macro '_cairo_atomic_ptr_cmpxchg'
  cargo:warning=  435 | #define _cairo_atomic_ptr_cmpxchg(x, oldv, newv) (_cairo_atomic_ptr_cmpxchg_return_old (x, oldv, newv) == oldv)
  cargo:warning=      |                                                                                         ^
  cargo:warning=cairo/src/cairo-atomic-private.h:370:104: note: expanded from macro '_cairo_atomic_ptr_cmpxchg_return_old'
  cargo:warning=  370 | #define _cairo_atomic_ptr_cmpxchg_return_old(x, oldv, newv) _cairo_atomic_ptr_cmpxchg_return_old_impl (x, oldv, newv)
  cargo:warning=      |                                                                                                        ^
  cargo:warning=cairo/src/cairo-atomic-private.h:367:51: note: passing argument to parameter 'x' here
  cargo:warning=  367 | _cairo_atomic_ptr_cmpxchg_return_old_impl (void **x, void *oldv, void *newv);
  cargo:warning=      |                                                   ^
  cargo:warning=3 errors generated.
```
