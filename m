From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Sun, 04 Nov 2018 19:10:33 +0000
Message-ID: <49734.rc230601081@nixpkgs.nixlore.dev>
In-Reply-To: <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r230601081
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -0,0 +1,103 @@
> [...]
> +       dockHookPath = (if cfg.dockHook != ""
> +                       then pkgs.writeScript "dock.hook"
> +                       else cfg.dockHookPath);
> +       undockHookPath = (if cfg.undockHook != ""
> +                         then pkgs.writeScript "undock.hook" cfg.undockHook
> +                         else cfg.undockHookPath);
> +     };
> +  in mkIf cfg.enable {

Could you add two assertions that check that only one of `undockHook` and `undockHookPath` (and some for `dock`) is set?
