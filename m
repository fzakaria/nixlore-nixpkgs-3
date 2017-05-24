From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Consolidate platform configurations (used for crossSystem)
Date: Wed, 24 May 2017 06:31:52 +0000
Message-ID: <26037.rc118171865@nixpkgs.nixlore.dev>
In-Reply-To: <26037.patch.c66ff8ec3ce3@nixpkgs.nixlore.dev>
References: <26037@nixpkgs.nixlore.dev> <26037.patch.c66ff8ec3ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26037#discussion_r118171865
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -0,0 +1,130 @@
> [...]
> +  pogoplug4 = {
> +    arch = "armv5tel";
> +    config = "armv5tel-softfloat-linux-gnueabi";
> +    float = "soft";
> +
> +    platform = platforms.pogoplug4;
> +
> +    inherit (platforms.pogoplug4) gcc;

can probably use platform here to make it more uniform
