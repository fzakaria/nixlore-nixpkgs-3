From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:57:40 +0000
Message-ID: <60380.rc280155381@nixpkgs.nixlore.dev>
In-Reply-To: <60380.patch.da8626982093@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.patch.da8626982093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280155381
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox/pro.nix b/pkgs/applications/networking/instant-messengers/rambox/pro.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
> +    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
> +  };
> +
> +  patches = [ ./fix-bash-args.patch ];

```suggestion
  postPatch = ''
    substituteInPlace resources/app.asar.unpacked/node_modules/ad-block/vendor/depot_tools/create-chromium-git-src \
      --replace "/usr/bin/env -S bash -e" "${stdenv.shell}"
    substituteInPlace resources/app.asar.unpacked/node_modules/ad-block/node_modules/bloom-filter-cpp/vendor/depot_tools/create-chromium-git-src \
      --replace "/usr/bin/env -S bash -e" "${stdenv.shell}"
  '';
```
is what I could come up with. This is not totally a blocker though.

This hotfixing does not carry the `set -e` of your patch, but I could build and run the app properly without it (on NixOS). Is it really necessary? Maybe on Darwin?
