From: "landure" <landure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] voxtype: add OSD frontends, fix PATH wrapping, enable upstream features
Date: Thu, 20 Aug 2026 06:46:48 +0000
Message-ID: <542882.rc3819238694@nixpkgs.nixlore.dev>
In-Reply-To: <542882@nixpkgs.nixlore.dev>
References: <542882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542882#discussion_r3819238694
X-GitHub-Login: landure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260820064648.iCSWtGdKzOxfUxA-DI5fhFelRmyvPrPoQ6aoFdc-Cec@z>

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

what if i want `voxtype-vulkan` with `osd-native` ?

Would it be relevant to add `voxtype-vulkan-osd-native` and `voxtype-onnx-osd-native` packages ?
