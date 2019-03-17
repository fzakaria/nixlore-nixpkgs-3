From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan applications no longer work
Date: Sun, 17 Mar 2019 16:18:45 +0000
Message-ID: <57770.c473680916@nixpkgs.nixlore.dev>
In-Reply-To: <57770@nixpkgs.nixlore.dev>
References: <57770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57770#issuecomment-473680916
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp I have found a [thread on Reddit](https://www.reddit.com/r/archlinux/comments/9ckot5/vulkan_how_to_use_amdvlk_instead_of_radv/e5bcczv) where they mention how to do so. Apparently, you can use an environment variable to load a different driver, like:
```
export VK_ICD_FILENAMES="/usr/share/vulkan/icd.d/amd_icd64.json"
```
Problem is, when going to `/run/opengl-driver/share/vulkan/icd.d`, the only two files there belong to the Intel implementation, and the "Radeon" (probably `radv`) implementation. Opening ` radeon_icd.x86_64.json` shows a short json, which points to the actual driver at `/nix/store/l82ykh9qpal4yr2szpafiklppwrrbxsk-mesa-noglu-18.3.4-drivers/lib/libvulkan_radeon.so`. Opening said directory shows that there are only shared objects for the Intel implementation and the Radeon implementation, so it seems NixOS doesn't ship `amdvlk` at all.

Given the way Vulkan drivers seem to work, it may be worth trying to just make a package for https://github.com/GPUOpen-Drivers/AMDVLK to make some quick tests. Sadly, from what I am seeing, both Steam and Proton seem to include their own Vulkan drivers, so this may not be the Panacea, but at least it would be the beginning of a patch.
