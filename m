From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpv: fix drm and vulkan support
Date: Fri, 12 Jul 2019 22:03:12 +0000
Message-ID: <64442.c511047665@nixpkgs.nixlore.dev>
In-Reply-To: <64442@nixpkgs.nixlore.dev>
References: <64442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64442#issuecomment-511047665
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're getting 
```
Package ‘vulkan-headers-1.1.106’ in /private/var/lib/ofborg/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/lnl7-mac/pkgs/development/libraries/vulkan-headers/default.nix:16 is not supported on ‘x86_64-darwin’, refusing to evaluate.
```

on darwin.

vulkan-headers has darwin support
* https://github.com/KhronosGroup/Vulkan-Headers/blob/master/BUILD.md#building-on-macos

But I'm not sure how much work would be required for that to be useful on MacOS.
So I guess `mpv` shouldn't have `libplacebo` on darwin.
