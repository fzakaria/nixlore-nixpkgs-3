From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Sat, 13 Jun 2020 19:31:11 +0000
Message-ID: <82305.c643667661@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-643667661
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried a few things and while it doesn’t change anything, adding `amdvlk` to `hardware.opengl.extraPackages` seems like a cleaner way than `environment.systemPackages`.
Adding it to any of those means both, radv/mesa and amdvlk will be found and exposed as possible GPUs. `vulkaninfo | grep GPU` (part of `vulkan-tools`) looks like this for me:
```
…
GPU id : 0 (AMD Radeon (TM) RX 480 Graphics):
GPU id : 1 (AMD RADV POLARIS10 (LLVM 9.0.1)):
GPU id : 0 (AMD Radeon (TM) RX 480 Graphics):
GPU id : 1 (AMD RADV POLARIS10 (LLVM 9.0.1)):
…
```

Every application decides itself which GPU/which driver it uses or it allows the user to choose. To force a certain driver, e.g. amdvlk or radv, setting
```
# amdvlk
VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json
# or radv
VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/radeon_icd.x86_64.json
```
can be used. If amdvlk is in `environment.systemPackages` instead of `hardware.opengl.extraPackages` it would be `VK_ICD_FILENAMES=/run/current-system/sw/share/vulkan/icd.d/amd_icd64.json`.
Running `env VK_ICD_FILENAMES=/run/opengl-driver/share/vulkan/icd.d/amd_icd64.json vulkaninfo | grep GPU` can be used to confirm the driver(s) in use.
