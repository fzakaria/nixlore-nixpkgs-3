From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Fri, 29 May 2026 17:11:41 +0000
Message-ID: <519313.rc3325860018@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.aae3df1ecc2b@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.aae3df1ecc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r3325860018
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260529171141.NpiB0eIEAwkohzDGWNv4YPIsC-PlByT8YLDZwkQsy9I@z>

> diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
> @@ -84,6 +86,8 @@ let
>          # github and nvidia use different compression algorithms,
>          # use an invalid file extension to force detection.
>          extension = "tar.??";
> +        # do not try to retry 4xx errors
> +        curlOptsList = [ "--no-retry-all-errors" ];

Why is this required?
