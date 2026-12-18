From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.nvidiaPackages.vulkan_beta: 621.73.04 -> 621.73.07
Date: Fri, 18 Dec 2026 23:42:41 +0000
Message-ID: <604451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604451
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218234241.I0vyhN-6G0zmRxUJqr1Ufg1L1g96SZbDQnNLkDNzzHk@z>

- December 18th, 2026 - Windows 621.72, Linux 621.73.07
  - New:
    - [VK_NV_application_driver_state](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_application_driver_state.html) [Windows] (Requires upcoming Vulkan loader support)
    - [VK_NV_video_encode_downsampled_pictures](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_video_encode_downsampled_pictures.html)
    - [VK_NV_video_encode_rate_limited_quantization_map](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_video_encode_rate_limited_quantization_map.html)
    - [VK_NV_ycbcr_image_mipmaps](https://registry.khronos.org/vulkan/specs/latest/man/html/VK_NV_ycbcr_image_mipmaps.html)
  - Fixes:
    - Fix an exception in vkCreateShadersEXT when shaders query the size, levels or samples of combined image samplers with VK_EXT_descriptor_heap
    - Fix VK_EXT_descriptor_heap embedded sampler slots not being released when pipelines and shader objects are destroyed
    - Fix 16-bit integer texture conversions saturating instead of truncating
    - Fix matrix multiplications returning +0.0 instead of -0.0 with SignedZeroInfNanPreserve
    - Vulkan Video fixes for H.264 and H.265 decode error concealment, and for transfers recorded before video operations on video queues that also support compute

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604451
base-commit: 28d7844fd038745cc566b4395db559dbf7432128
