From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Wed, 23 Dec 2020 11:02:16 +0000
Message-ID: <88093.rc547902381@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc428773569@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc428773569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r547902381
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/swapspace/default.nix b/pkgs/os-specific/linux/swapspace/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchgit {
> +    url = "https://github.com/Tookmund/Swapspace.git";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "1hbxaq05zdfhw5c8lypnl1qvh7n9ng0nawlizs9g6l77z8sn0ji8";
> +    fetchSubmodules = false;
> +  };
> +
> +  # TODO patch runcommands to include path to mkswap, swapon/off, btrfs (optional)

`substituteInPlace` doesn't fail, just complains to stdout and silently regresses. `substituteAll` on a patch is the cleaner way to do this.
