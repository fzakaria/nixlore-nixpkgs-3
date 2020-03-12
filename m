From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Which Chromium flavors to build on Hydra?
Date: Thu, 12 Mar 2020 21:44:03 +0000
Message-ID: <82443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82443
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we only build the following package on Hydra:
- `chromium` (on both `nixos-unstable` and `nixos-stable`)

But since the build times are very high, it might make sense to add additional popular flavors.

Potential candidates (+ combinations):
- [x] `ungoogled-chromium`: Pretty popular and IIRC already includes the VA-API patches by default
  - Depends on https://github.com/NixOS/nixpkgs/pull/76082 (actually there are multiple PRs)
- [x] VA-API: With the VA-API patches
  - **Implementation:** Built by default, can be enabled in the wrapper via `enableVaapi = true;`
  - Would be great if we could enable these patches (actually only one small patch) by default
  - Last time it was disabled due to issues with the `radeon` driver (at least on some AMD GPUs)
  - I can confirm this issues with my HD 6950, but VA is only enabled with if I use `--ignore-gpu-blacklist` - i.e. if the blacklist is good enough it might be fine. -> Would be great if we could apply the patches but VA is disabled by default (independent of the GPU).
  - Very useful for laptops! Basically required e.g. for/beyond 1080p@60Hz on YouTube and Google Stadia.
- `chromium-widevine`: Shouldn't require a rebuild (TODO: verify)
- `chromium-ozone`: For native Wayland support
  - Alternative: https://github.com/colemickens/nixpkgs-chromium
  - Might soon be the default (finally):
    - 2019: [Chromium's Ozone Wayland Back-End Is Now Considered Beta, Aiming To Ship Next Year](https://www.phoronix.com/scan.php?page=news_item&px=Ozone-Wayland-Next-Year)
    - 2020: [Chrome Is Reaching The Point Of Good X11 + Wayland Support In Same Build](https://www.phoronix.com/scan.php?page=news_item&px=Chrome-Ozone-X11-Build-Good)

Unlikely candidates:
- `chromiumBeta`, `chromiumDev`: Our support should focus on the stable channel.

Testing: `chromium` should always work, other flavors should be provided on a best effort basis (or have a dedicated maintainer).

Ideally we'd have at most two different flavors to keep it manageable and avoid unnecessary Hydra overhead.

What other distributions do: TODO, see e.g. https://repology.org/projects/?search=chromium
Additional resources:
- https://chromium.googlesource.com/chromium/src/+/master/docs/gpu/vaapi.md#VaAPI-on-Linux
  - Suggests that at least `--ignore-gpu-blacklist` is always required
- https://chromium.googlesource.com/chromium/src.git/+/master/docs/ozone_overview.md
- ...

Status: **WIP, please add feedback, suggestions, general thoughts, etc.**

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82443
