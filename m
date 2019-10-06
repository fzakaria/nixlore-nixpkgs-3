From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] leap-motion: init at 2.3.1
Date: Sun, 06 Oct 2019 11:37:43 +0000
Message-ID: <70522.rc331784484@nixpkgs.nixlore.dev>
In-Reply-To: <70522.patch.4eb5df74949d@nixpkgs.nixlore.dev>
References: <70522@nixpkgs.nixlore.dev> <70522.patch.4eb5df74949d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70522#discussion_r331784484
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/leap-motion.nix b/nixos/modules/hardware/leap-motion.nix
> @@ -0,0 +1,34 @@
> [...]
> +      after = [ "systemd-udev-settle.service" ];
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        Restart = "always";
> +        ExecStart = "${pkgs.leap-motion}/bin/leapd";
> +        ExecStop  = "${pkgs.killall}/bin/killall -9 leapd"; # leapd will not respond to SIGINT

```suggestion
        ExecStop  = "${pkgs.coreutils}/bin/kill -SIGKILL $MAINPID"; # leapd will not respond to SIGINT
```
