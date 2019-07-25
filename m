From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: add trim service
Date: Thu, 25 Jul 2019 09:40:41 +0000
Message-ID: <65331.rc307206619@nixpkgs.nixlore.dev>
In-Reply-To: <65331.patch.1d86714a2b6a@nixpkgs.nixlore.dev>
References: <65331@nixpkgs.nixlore.dev> <65331.patch.1d86714a2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65331#discussion_r307206619
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -535,5 +546,20 @@ in
>          };
>        };
>      })
> +
> +    (mkIf cfgTrim.enable {
> +      systemd.timers.zpool-trim = {

Isn't it short to just add `startAt` to the service itself? The timer then gets created automatically.
