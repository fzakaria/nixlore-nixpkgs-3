From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Sat, 05 Jun 2021 09:56:26 +0000
Message-ID: <88093.rc645970752@nixpkgs.nixlore.dev>
In-Reply-To: <88093.rc428773569@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.rc428773569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r645970752
X-GitHub-Login: wmertens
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

The btrfs executable is no longer used and the other invocations are very straightforward and likely to keep working across versions, so I opted to keep this approach for easier maintenance.
