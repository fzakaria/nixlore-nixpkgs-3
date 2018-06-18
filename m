From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] linux: translate config to structured config
Date: Mon, 18 Jun 2018 09:26:39 +0000
Message-ID: <41393.rc196014892@nixpkgs.nixlore.dev>
In-Reply-To: <41393.patch.727a3513b567@nixpkgs.nixlore.dev>
References: <41393@nixpkgs.nixlore.dev> <41393.patch.727a3513b567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41393#discussion_r196014892
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
> @@ -24,7 +24,7 @@ in {
>    modDirVersion ? version,
>    # The kernel source (tarball, git checkout, etc.)
>    src,
> -  # Any patches
> +  # a list of { name=..., patch=..., } patches

add "extraConfig"
