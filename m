From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Switch to schedutil governor
Date: Sat, 14 Jul 2018 13:13:01 +0000
Message-ID: <42330.rc202514684@nixpkgs.nixlore.dev>
In-Reply-To: <42330.patch.fb5a33b7f347@nixpkgs.nixlore.dev>
References: <42330@nixpkgs.nixlore.dev> <42330.patch.fb5a33b7f347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42330#discussion_r202514684
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -75,6 +75,11 @@ with stdenv.lib;
>    ''}
>    INTEL_IDLE y
>    CPU_FREQ_DEFAULT_GOV_PERFORMANCE y
> +  ${optionalString (versionAtLeast version "4.9") ''
> +    CPU_FREQ_GOV_SCHEDUTIL y

@NeQuissimus 
Since its been almost a month without feedback from other people here, I think it would be fine to just allow people to use schedutil but not change the default governor yet. Currently no one can use this.
