From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftshader: init at 2020-03-31
Date: Wed, 01 Apr 2020 05:39:24 +0000
Message-ID: <83874.c607044580@nixpkgs.nixlore.dev>
In-Reply-To: <83874@nixpkgs.nixlore.dev>
References: <83874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83874#issuecomment-607044580
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For this to play nicely in a larger environment, it'll need some changes:
- The .json manifest should be installed in `share/vulkan/icd.d`
- The .json manifest's `"library_path"` field should reference the full absolute path to libvk_swiftshader.so
- libvulkan.so and .so.1 should probably be omitted entirely; NixOS already packages the Vulkan loader separately.

I expect something similar is necessary for the EGL library, but I'm not an expert on how glvnd works. See e.g. `${mesa.drivers}/share/glvnd/egl_vendor.d/50_mesa.json`.

These changes should make it possible for swiftshader to exist as a first-class graphics device on a NixOS system alongside any actual hardware, and if upstreamed would likely be similarly useful to other distros. Otherwise, it will conflict with the regular graphics infrastructure.
