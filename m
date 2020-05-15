From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifmetric: init at 0.3
Date: Fri, 15 May 2020 04:43:46 +0000
Message-ID: <79186.rc425563040@nixpkgs.nixlore.dev>
In-Reply-To: <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
References: <79186@nixpkgs.nixlore.dev> <79186.patch.bba87076b9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79186#discussion_r425563040
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ifmetric/default.nix b/pkgs/os-specific/linux/ifmetric/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  patches = [
> +    (fetchurl {
> +      url = "https://launchpadlibrarian.net/85974387/10_netlink_fix.patch";
> +      sha256 = "1pnlcr0qvk0bd5243wpg14i387zp978f4xhwwkcqn1cir91x7fbc";
> +    })
> +  ];
> +
> +  buildInputs = [ lynx ];

generally see patches after inputs
```suggestion
  buildInputs = [ lynx ];
  patches = [
    (fetchurl {
      url = "https://launchpadlibrarian.net/85974387/10_netlink_fix.patch";
      sha256 = "1pnlcr0qvk0bd5243wpg14i387zp978f4xhwwkcqn1cir91x7fbc";
    })
  ];
```
