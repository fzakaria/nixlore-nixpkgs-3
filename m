From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: init at 2020.Q2.5
Date: Tue, 24 Mar 2020 10:03:21 +0000
Message-ID: <82305.c603144584@nixpkgs.nixlore.dev>
In-Reply-To: <82305@nixpkgs.nixlore.dev>
References: <82305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82305#issuecomment-603144584
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vkcube` and `vulkaninfo` both work with amdvlk and there is nothing particularly wrong with your setup but there are a few weird errors.

If `$DISPLAY` is **not** set, `vulkaninfo` works fine with amdvlk and radv.
If `$DISPLAY` is set, `vulkaninfo` only works with amdvlk if the following packages are in `$LD_LIBRARY_PATH`: `xorg.libX11`.
If `$DISPLAY` is set, `vkcube` only works with amdvlk if the following packages are in `$LD_LIBRARY_PATH`: `xorg.libX11`, `xorg.libxcb`, `xorg.libxshmfence`.
`$WAYLAND_DISPLAY` is ignored by both, they only work with xwayland.

I also tested the code of a simple Vulkan tutorial with SDL (with Wayland support).
If `$WAYLAND_DISPLAY` is set, works out-of-the-box with amdvlk and radv.
If only `$DISPLAY` is set on xwayland, it hangs somewhere when presenting the swapchain, happens for amdvlk and radv.

I added these libraries to the rpath, so `vkcube` and `vulkaninfo` should now work without any extra configuration.
