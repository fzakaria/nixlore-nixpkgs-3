From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Issue with vulkan and related packages
Date: Fri, 28 Feb 2020 13:18:21 +0000
Message-ID: <81290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81290
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the content of `/nix/store/s1wrbh5lprvifmdj1l0qmjgzg8pxc85h-vulkan-loader-1.1.114.0-dev/lib/pkgconfig/vulkan.pc` on my system:

```
prefix=/nix/store/gj752368s9jdplvszcq3p37jfk6h4w88-vulkan-loader-1.1.114.0
exec_prefix=/nix/store/gj752368s9jdplvszcq3p37jfk6h4w88-vulkan-loader-1.1.114.0
libdir=${exec_prefix}//nix/store/gj752368s9jdplvszcq3p37jfk6h4w88-vulkan-loader-1.1.114.0/lib
includedir=/nix/store/s1wrbh5lprvifmdj1l0qmjgzg8pxc85h-vulkan-loader-1.1.114.0-dev/include

Name: Vulkan-Loader
Description: Vulkan Loader
Version: 1.1.114
Libs: -L${libdir} -lvulkan
Libs.private:  -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc
Cflags: -I${includedir}
```

It has `includedir` set to `/nix/store/s1wrbh5lprvifmdj1l0qmjgzg8pxc85h-vulkan-loader-1.1.114.0-dev/include`, which does not exist. This path should point to the include directory of vulkan-headers package.

Also, the `glfw3` package contain headers that include headers from vulkan-headers package. Should the pc file for glfw3 add vulkan-headers to the include path?


**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.80, NixOS, 19.09.976.c75de8bc12c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(saga): `"nixos-19.09-19.09.2070.b9cb3b2fb2f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81290
