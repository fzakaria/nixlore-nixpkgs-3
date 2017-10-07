From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 08:09:51 +0000
Message-ID: <30128.rc143325751@nixpkgs.nixlore.dev>
In-Reply-To: <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143325751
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

as you added an assertion to ensure that `notifier` contains a useful script, `default = null` is not a good idea, right?
