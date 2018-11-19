From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 12:36:38 +0000
Message-ID: <49734.rc234602459@nixpkgs.nixlore.dev>
In-Reply-To: <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234602459
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
> +        };
> +    in
> +    mkIf cfg.enable {
> +    assertions = [
> +      # verify that only one of (dockHook | dockHookPath) is defined
> +      {
> +        assertion =
> +         if ((cfg.dockHook != null && cfg.dockHook != "") && (cfg.dockHookPath != ""))

This can be simplified to `assertion = dockHook == "" || dockHookPath == "";` (same for undock)
(removing null as suggested and simplify)
