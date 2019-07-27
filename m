From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/xdg: disable portals (again, again)
Date: Sat, 27 Jul 2019 03:50:07 +0000
Message-ID: <65449.rc307951783@nixpkgs.nixlore.dev>
In-Reply-To: <65449.patch.1b21c9db91e4@nixpkgs.nixlore.dev>
References: <65449@nixpkgs.nixlore.dev> <65449.patch.1b21c9db91e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65449#discussion_r307951783
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/xdg/portal.nix b/nixos/modules/config/xdg/portal.nix
> @@ -28,10 +40,17 @@ with lib;
>  
>      in mkIf cfg.enable {
>  
> +      assertions = [
> +        { assertion = (cfg.gtkUsePortal -> cfg.extraPortals != []);
> +          message = "Setting xdg.portal.gtkUsePortal to true without a XDG portal implementation in xdg.portal.extraPortals will cause things to break.";

Could we nudge the user towards an option or a solution, instead of only admonishing them for their choice?
