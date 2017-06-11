From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-daemon: Add CPU and IO weight options
Date: Sun, 11 Jun 2017 23:29:00 +0000
Message-ID: <26520.rc121294438@nixpkgs.nixlore.dev>
In-Reply-To: <26520.rc121294366@nixpkgs.nixlore.dev>
References: <26520@nixpkgs.nixlore.dev> <26520.rc121294366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26520#discussion_r121294438
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -725,6 +725,8 @@ in
>  
>        "systemd/system.conf".text = ''
>          [Manager]
> +        DefaultCPUAccounting=yes
> +        DefaultBlockIOAccounting=yes

When testing on my own system, the CPU accounting didn't seem to work without this setting. (But worked just fine even though I accidentally put it in user.conf instead of system.conf the first time, so I'm not sure what's going on.)

I can't test the IO accounting, you may well be right about that. What should I be using instead? My manual (man systemd-system.conf) just lists this one.
