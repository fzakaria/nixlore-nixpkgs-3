From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rambox-pro: init at 1.1.2
Date: Wed, 01 May 2019 17:11:38 +0000
Message-ID: <60380.rc280140551@nixpkgs.nixlore.dev>
In-Reply-To: <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
References: <60380@nixpkgs.nixlore.dev> <60380.patch.822614b0ddc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60380#discussion_r280140551
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix b/pkgs/applications/networking/instant-messengers/rambox-pro/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [ autoPatchelfHook makeWrapper nodePackages.asar ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/ramboxapp/download/releases/download/v${version}/RamboxPro-${version}-linux-x64.tar.gz";
> +    sha256 = "0rrfpl371hp278b02b9b6745ax29yrdfmxrmkxv6d158jzlv0dlr";
> +  };
> +
> +  patches = [ ./remove-bash-args.patch ];

I wonder if `patchShebangs` would be sufficient here or not...
We try to avoid hosting patches in-tree unless absolutely necessary.

EDIT: well I tried but `patchShebangs` throws
```shell
unsupported interpreter directive "/usr/bin/env -S bash -e"  (set dontPatchShebangs=1 and handle shebang patching yourself)
```
