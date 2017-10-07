From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 13:41:16 +0000
Message-ID: <30128.rc143331011@nixpkgs.nixlore.dev>
In-Reply-To: <30128.rc143329248@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.rc143329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143331011
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -45,28 +55,80 @@ in
>          };
>  
>          notifier = mkOption {
> -          default = "notify-send 'Locking in 10 seconds'";
> -          type = types.string;
> +          default = null;
> +          example = "notify-send 'Locking in 10 seconds'";

I just got it working. I need to have `notify-osd` running and then `notify-send` works, which means anyone using `notify-send` has to enable/run the daemon manually. I think this is not for the xautolock module to handle, right?
If so, I'd just prefix the command in the example :)
