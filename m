From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia_x11: Vulkan functionality is broken in nixos-unstable channel
Date: Tue, 03 Sep 2019 09:41:10 +0000
Message-ID: <67997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67997
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent update to `nixos-unstable` broke vulkan functionality. `vulkaninfo` fails with error message
```
Cannot create Vulkan instance.
This problem is often caused by a faulty installation of the Vulkan driver or attempting to use a GPU that does not support Vulkan.
/build/source/vulkaninfo/vulkaninfo.c:923: failed with VK_ERROR_INCOMPATIBLE_DRIVER
```

I'm using nvidia driver 435.21

**To Reproduce**
Steps to reproduce the behavior:
1. Install vulkan-tools
2. Run vulkaninfo

**Expected behavior**
`vulkaninfo` should not fail with error.

**Metadata**
```
- system: `"x86_64-linux"`
 - host os: `Linux 5.2.11, NixOS, 19.09pre191505.7d5375ebf4c (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3pre6895_84de821`
 - channels(root): `"nixos-19.09pre191505.7d5375ebf4c"`
 - channels(alapshin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67997
