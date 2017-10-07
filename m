From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 13:17:25 +0000
Message-ID: <30128.rc143330537@nixpkgs.nixlore.dev>
In-Reply-To: <30128.rc143329248@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.rc143329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143330537
X-GitHub-Login: Ma27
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

true, but the example is just for documentation purposes and nothing that actually influences the system, right?
