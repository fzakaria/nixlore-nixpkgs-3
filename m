From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVIDIA glm failing to compile on unstable
Date: Thu, 01 Mar 2018 14:05:53 +0000
Message-ID: <36165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36165
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
On nixos-unstable libglvnd (I think) has been failing to build since about a week ago.

Build log: https://gist.github.com/anonymous/aec41c36db63f22edc64c0ad678cb2e1
```
In file included from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix.inl:399:0,
                 from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix.hpp:149,
                 from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/type_mat2x2.inl:4,
                 from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/type_mat2x2.hpp:182,
                 from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/mat2x2.hpp:6,
                 from /nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/glm.hpp:71,
                 from /tmp/nix-build-slop-7.3.49.drv-0/source/src/mouse.hpp:25,
                 from /tmp/nix-build-slop-7.3.49.drv-0/source/src/mouse.cpp:3:
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl: In function 'typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type glm::outerProduct(const vecTypeA<T, P>&, const vecTypeB<T, P>&) [with T = float; glm::precision P = (glm::precision)5; vecTypeA = glm::tvec4; vecTypeB = glm::tvec4; typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type = glm::tmat4x4<float, (glm::precision)5>]':
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:67:27: error: 'const struct glm::tvec4<float, (glm::precision)5>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                           ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:67:35: error: 'const struct glm::tvec4<float, (glm::precision)5>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                   ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:67:79: error: 'glm::tmat4x4<float, (glm::precision)5>::col_type {aka struct glm::tvec4<float, (glm::precision)5>}' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                                                               ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl: In function 'typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type glm::outerProduct(const vecTypeA<T, P>&, const vecTypeB<T, P>&) [with T = float; glm::precision P = (glm::precision)4; vecTypeA = glm::tvec4; vecTypeB = glm::tvec4; typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type = glm::tmat4x4<float, (glm::precision)4>]':
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:75:27: error: 'const struct glm::tvec4<float, (glm::precision)4>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                           ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:75:35: error: 'const struct glm::tvec4<float, (glm::precision)4>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                   ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:75:79: error: 'glm::tmat4x4<float, (glm::precision)4>::col_type {aka struct glm::tvec4<float, (glm::precision)4>}' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                                                               ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl: In function 'typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type glm::outerProduct(const vecTypeA<T, P>&, const vecTypeB<T, P>&) [with T = float; glm::precision P = (glm::precision)3; vecTypeA = glm::tvec4; vecTypeB = glm::tvec4; typename glm::detail::outerProduct_trait<T, P, colType, rowType>::type = glm::tmat4x4<float, (glm::precision)3>]':
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:83:27: error: 'const struct glm::tvec4<float, (glm::precision)3>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                           ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:83:35: error: 'const struct glm::tvec4<float, (glm::precision)3>' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                   ^~~~
/nix/store/pm0nr7m1h7ph01hs636wvqng63dg4v1q-glm-0.9.8.5/include/glm/detail/func_matrix_simd.inl:83:79: error: 'glm::tmat4x4<float, (glm::precision)3>::col_type {aka struct glm::tvec4<float, (glm::precision)3>}' has no member named 'data'
   glm_mat4_outerProduct(c.data, r.data, *reinterpret_cast<__m128(*)[4]>(&m[0].data));
                                                                               ^~~~
```
### Steps to reproduce
- Update to the latest nixos-unstable channel
- Run `sudo nixos-rebuild switch --upgrade` with nvidia in `videoDrivers`

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.81, NixOS, 18.03pre127921.9b25b9347d9 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(srid): `""`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36165
