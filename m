From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Swapspace: dynamically manage swapspace on NixOS
Date: Thu, 21 May 2020 16:39:05 +0000
Message-ID: <88093.rc428773569@nixpkgs.nixlore.dev>
In-Reply-To: <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
References: <88093@nixpkgs.nixlore.dev> <88093.patch.b95508166ba8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88093#discussion_r428773569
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

That TODO is leftover from the `patchPhase` below?

sed tends to silently break and not apply anymore.

To make this more robust, we usually provide a patch that replaces sources with placeholders, and then do a `substituteAll` on the patch file with the actual occurences - see the bazel derivation for an example.
