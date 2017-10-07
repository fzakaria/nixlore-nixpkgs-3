From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 13:22:00 +0000
Message-ID: <30128.rc143330621@nixpkgs.nixlore.dev>
In-Reply-To: <30128.rc143329248@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.rc143329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143330621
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

@Mic92 No it actually won't, but I'm not sure what example should be used there, so I kept the previous one. I'd prefix it as you did if this example with notify-send is acceptable, even though it does not notify me on my own system like that. I'm using i3wm and here it probably would be more fitting to use something like `i3-nagbar -m 'locking soon'`.
I'm open for suggestions :)
