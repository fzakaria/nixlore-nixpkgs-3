From: "cyraxjoe" <cyraxjoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 20:30:06 +0000
Message-ID: <49734.rc234770886@nixpkgs.nixlore.dev>
In-Reply-To: <49734.rc234602459@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.rc234602459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234770886
X-GitHub-Login: cyraxjoe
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

This was the original approach, but changed because of the idea of `null` intending "I don't care" and a string that you want to evaluate this as a script. I can make as it was before.
