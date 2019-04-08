From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Mon, 08 Apr 2019 10:34:33 +0000
Message-ID: <59105.rc272981784@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#discussion_r272981784
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -57,4 +57,62 @@ rec {
> [...]
> +
> +      unpackPhase = "true";
> +      installPhase = ''
> +        unxz -c $src > $out
> +      '';
> +    };
> +  in rec {
> +    patch = unpackedPatch;

Unfortunately (@worldofpeace) does the patchset not apply on the kernel sources.

I'm not sure why, though. Maybe the kernel is too new (as in patchlevel-version)?
