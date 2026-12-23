From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Wed, 23 Dec 2026 11:42:07 +0000
Message-ID: <595228.rc5031954215@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r5031954215
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223114207.o0S51Dwo0yfBklEqboHP5xYBPiUlUh5jgwRfMbfhDyU@z>

> diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  outputs = [
> +    "out"
> +    "dev"
> +  ];
> +
> +  patches = [
> +    # Escape shell expansions in udev PROGRAM rules (dmfrpro, qualcomm/fastrpc#441).
> +    (fetchpatch {

Version 1.0.11 won't be released fastly, and nixos guys dislike vendoring the patches. I believe we can continue with de-facto broken 1.0.10 version unmodified and merge it just for unblocking other PRs (like qcom-va-driver and llama-cpp-hexagon)

And simply wait for 1.0.11 where we merge all these bugfixes (because we also need critical bugfixes from @burk3 to be merged as well)
