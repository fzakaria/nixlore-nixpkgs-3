From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 11:05:07 +0000
Message-ID: <30128.rc143328315@nixpkgs.nixlore.dev>
In-Reply-To: <30128.rc143325751@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.rc143325751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143328315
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

Ah, I did this so that you'd have to take care of the script when you set `enableNotifier` to true, because the previous default `notify-send` was not mentioned in the manpage and would add another dependency.
