From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Added ROCK kernel which is required by AMDs ROCm project
Date: Mon, 11 Dec 2017 23:29:31 +0000
Message-ID: <32376.rc156232648@nixpkgs.nixlore.dev>
In-Reply-To: <32376.rc155173996@nixpkgs.nixlore.dev>
References: <32376@nixpkgs.nixlore.dev> <32376.rc155173996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32376#discussion_r156232648
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix b/pkgs/os-specific/linux/kernel/linux-4.11-kfd.nix
> @@ -0,0 +1,19 @@
> [...]
> +  modDirVersion = "${ver}";
> +  extraMeta.branch = "4.11";
> +
> +  src = fetchFromGitHub {
> +    owner = "RadeonOpenCompute";
> +    repo = "ROCK-Kernel-Driver";
> +    # url = "https://github.com/RadeonOpenCompute/ROCK-Kernel-Driver.git";
> +    rev = "roc-1.6.x";

The latest tag is for 1.5 it seems, perhaps that is too old? In that case, using the commit id might be a little better than just the branch, until a tag is created.
