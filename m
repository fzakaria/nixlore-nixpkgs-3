From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-minipli: Init at 4.9.40
Date: Sat, 05 Aug 2017 12:25:13 +0000
Message-ID: <27935.rc131521178@nixpkgs.nixlore.dev>
In-Reply-To: <27935.rc131518452@nixpkgs.nixlore.dev>
References: <27935@nixpkgs.nixlore.dev> <27935.rc131518452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27935#discussion_r131521178
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-minipli.nix b/pkgs/os-specific/linux/kernel/linux-minipli.nix
> @@ -0,0 +1,30 @@
> [...]
> +  version = "4.9.40";
> +  sha256 = "1rv345hciwc1mjz6r8wx8f0fqd4mkc84q36nna7xq1rlgml8m933";
> +in
> +
> +import ./generic.nix (args // {
> +  inherit version;
> +
> +  extraMeta.branch = intersperse "." (take 2 (splitString "." version));

For the moment it would. But as soon as the kernel switches to the next LTS version, this would need to change. I believe my solution is safer.
