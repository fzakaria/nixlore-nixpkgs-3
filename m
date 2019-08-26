From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: enable systemd cgroup accounting by default
Date: Mon, 26 Aug 2019 11:35:04 +0000
Message-ID: <66984.rc317563130@nixpkgs.nixlore.dev>
In-Reply-To: <66984.rc317558710@nixpkgs.nixlore.dev>
References: <66984@nixpkgs.nixlore.dev> <66984.rc317558710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66984#discussion_r317563130
X-GitHub-Login: flokli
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

They're enabled by default - see the commit message doing this change.
