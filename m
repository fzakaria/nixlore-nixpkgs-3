From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpio-tools: init in kernel 5.4
Date: Mon, 04 May 2020 12:27:28 +0000
Message-ID: <86391.rc419398148@nixpkgs.nixlore.dev>
In-Reply-To: <86391.patch.89d3a605e31b@nixpkgs.nixlore.dev>
References: <86391@nixpkgs.nixlore.dev> <86391.patch.89d3a605e31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86391#discussion_r419398148
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16859,6 +16859,8 @@ in
>  
>      perf = callPackage ../os-specific/linux/kernel/perf.nix { };
>  
> +    gpio-utils = callPackage ../os-specific/linux/kernel/gpio-utils.nix { };

Do we really need to build those for every kernel version? I would assume that the kernel interfaces are sort of stable across releases.
