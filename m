From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 14:43:49 +0000
Message-ID: <30128.rc143332462@nixpkgs.nixlore.dev>
In-Reply-To: <30128.rc143329248@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.rc143329248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143332462
X-GitHub-Login: Mic92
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

Using the following value should do the trick:

```
example = literalExample ''"${pkgs.libnotify}/bin/notify-send \"Locking in 10 seconds\"''';
```
