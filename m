From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Thu, 29 Oct 2026 04:27:23 +0000
Message-ID: <542882.rc4408686321@nixpkgs.nixlore.dev>
In-Reply-To: <542882.rc3819238694@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev> <542882.rc3819238694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#discussion_r4408686321
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261029042723.ljF-0R_ZOqdyyie7BWXJxkQX4KtaXUan_Q1p8L0r5Ec@z>

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3003,8 +3003,14 @@ with pkgs;
> [...]
> +  voxtype-vulkan = callPackage ../by-name/vo/voxtype/package.nix {
> +    vulkanSupport = true;
> +    osdGtk4Support = true;
> +  };
> +  voxtype-onnx = callPackage ../by-name/vo/voxtype/package.nix {
> +    onnxSupport = true;
> +    osdGtk4Support = true;
> +  };

Added voxtype-vulkan-osd-native and voxtype-onnx-osd-native wrappers with both OSD frontends. Kept defaults lean by not enabling native on the existing wrappers.

Note: voxtype-onnx-osd-native ships without vulkan-loader per the gating above and relies on GLES fallback. vulkan-osd-native is unaffected since vulkanSupport is true there.
