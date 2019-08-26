From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: enable systemd cgroup accounting by default
Date: Mon, 26 Aug 2019 11:18:28 +0000
Message-ID: <66984.rc317558710@nixpkgs.nixlore.dev>
In-Reply-To: <66984.patch.0fb17141fb2c@nixpkgs.nixlore.dev>
References: <66984@nixpkgs.nixlore.dev> <66984.patch.0fb17141fb2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66984#discussion_r317558710
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -804,10 +804,10 @@ in
>          [Manager]
>          ${optionalString config.systemd.enableCgroupAccounting ''
>            DefaultCPUAccounting=yes
> +          DefaultBlockIOAccounting=yes
>            DefaultIOAccounting=yes
>            DefaultBlockIOAccounting=yes
> -          DefaultMemoryAccounting=yes

Why does MemoryAccounting have to go (and Tasks for that matter)?
