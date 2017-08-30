From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Wed, 30 Aug 2017 09:03:39 +0000
Message-ID: <28726.rc136011975@nixpkgs.nixlore.dev>
In-Reply-To: <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.patch.e0b44a09b84e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136011975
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

The `Nice=` property of systemd can do the same. Then `script` can be replaced by `service.ExecStart`.
