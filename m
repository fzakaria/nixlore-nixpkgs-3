From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] interception-tools: init at 0.1.1
Date: Thu, 31 Aug 2017 01:54:19 +0000
Message-ID: <28726.rc136230591@nixpkgs.nixlore.dev>
In-Reply-To: <28726.rc136011975@nixpkgs.nixlore.dev>
References: <28726@nixpkgs.nixlore.dev> <28726.rc136011975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28726#discussion_r136230591
X-GitHub-Login: vyp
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

Thanks, updated. I didn't know about `Nice`.

And yeah if you check the manpage for `systemd.exec` and search for nice, it says that -20 is the highest priority. But I just got this from the [package readme](https://gitlab.com/interception/linux/tools#execution), where it says that it increases the `udevmon` priority since it'll be responsible for a vital input device, just to make sure it stays "responsible".
