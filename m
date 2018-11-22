From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vulkan-validation-layers FTBFS
Date: Thu, 22 Nov 2018 05:28:58 +0000
Message-ID: <50909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50909
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to spawn a nix-shell with vulkan-validation-layers

```
[ 44%] Building CXX object layers/CMakeFiles/VkLayer_parameter_validation.dir/parameter_validation.cpp.o
/build/source/build/layers/parameter_validation.cpp:45:887: error: 'VK_ACCESS_RESERVED_24_BIT_EXT' was not declared in this scope
```

### Steps to reproduce

`nix-shell -p vulkan-validation-layers`

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.79, NixOS, 19.03pre158246.6141939d6e0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(andy): `""`
 - channels(root): `"nixos-19.03pre158246.6141939d6e0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50909
