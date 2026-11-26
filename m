From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: 0-unstable-2026-11-01 -> 2026.51.1
Date: Thu, 26 Nov 2026 07:53:15 +0000
Message-ID: <584562.rc4705292847@nixpkgs.nixlore.dev>
In-Reply-To: <584562.rc4703819786@nixpkgs.nixlore.dev>
References: <584562@nixpkgs.nixlore.dev> <584562.rc4703819786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584562#discussion_r4705292847
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126075315.kYIsj4rGyfoPKisfHExzA1Epcd0-Kh0Bs0S6U9gxb00@z>

> diff --git a/pkgs/by-name/la/ladybird/patches/linux-native-egl.patch b/pkgs/by-name/la/ladybird/patches/linux-native-egl.patch
> @@ -0,0 +1,253 @@
> [...]
> +     }
> +     for (auto directory : { "/etc/glvnd/egl_vendor.d"sv, "/usr/share/glvnd/egl_vendor.d"sv })
> +         TRY(add_manifest_paths(paths, directory));
> ++
> ++    NixDriverLibraries nix_drivers;
> ++    for (auto directory : { "@NIX_DRIVER_LINK@/share/glvnd/egl_vendor.d"sv,
> ++             "@NIX_DRIVER_LINK@/share/vulkan/icd.d"sv })
> ++        TRY(add_manifest_paths(paths, directory, &nix_drivers));

I have added those and `drirc.d` as it was missing as well.
