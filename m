From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Various: Add support for raspberry pi 4.
Date: Sun, 08 Sep 2019 11:32:39 +0000
Message-ID: <68265.rc322004847@nixpkgs.nixlore.dev>
In-Reply-To: <68265.rc321990850@nixpkgs.nixlore.dev>
References: <68265@nixpkgs.nixlore.dev> <68265.rc321990850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68265#discussion_r322004847
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15692,10 +15692,39 @@ in
> [...]
> +  };
> +
> +  linux_rpi1 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
> +    kernelPatches = with kernelPatches; [
> +      bridge_stp_helper
> +    ];
> +    rpiVersion = 1;
> +  };

That's fair. An alias does seem like a better idea.
