From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Wed, 30 Aug 2017 10:44:50 +0000
Message-ID: <28726.rc136033775@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136011975@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136011975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136033775
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/interception-tools.nix b/nixos/modules/services/hardware/interception-tools.nix
> @@ -0,0 +1,60 @@
> [...]
> +  config = mkIf cfg.enable {
> +    systemd.services.interception-tools = {
> +      description = ''
> +        Minimal composable infrastructure on top of libudev and libevdev
> +      '';
> +      path = [ pkgs.bash pkgs.interception-tools ] ++ cfg.plugins;
> +      script = ''
> +        nice -n -20 udevmon -c \

Why is it actually necessary to change the nice level to lower priority at all? Shouldn't user input be processed as fast as possible?
