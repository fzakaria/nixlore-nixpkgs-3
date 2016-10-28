From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vulkan / amdgpu-pro update
Date: Fri, 28 Oct 2016 01:02:12 +0000
Message-ID: <19936.c256810973@nixpkgs.nixlore.dev>
In-Reply-To: <19936@nixpkgs.nixlore.dev>
References: <19936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19936#issuecomment-256810973
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ralith I've only tested on this amdgpu-pro driver, but it now installs in system packages, so I have
`/run/current-system/sw/share/vulkan/icd.d/amd_icd64.json` which points to `/nix/store/avrgqn78r2z7286sf76hj7d0fl5ndndb-amdgpu-pro-16.30-4.8.3/lib/amdvlk64.so`.

The layers are currently still in /share of the vulkan-loader package.  Since It searches XDG_DATA_DIRS, the loader and layers should work in either the system or user environment.

Nothing should really be needed in LD_LIBRARY_PATH or /etc.

The sdk demos work with and without validation.  You can build them with `nix-build -A vulkan-loader.demos`.

I've been trying to package something non-trivial using vk, but I haven't found a great candidate yet.  vkQuake builds and runs for me, but it needs some more work to package the non-free demo data (similar to the quake3 packages) so you can play it without manually unpacking the data.  The dolphin emulator hasn't had a release since the vk renderer went in.  Suggestions are welcome.
