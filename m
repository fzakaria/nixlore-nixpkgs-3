From: "nand0p" <nand0p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hologram: 8d86e3f -> d20d1c3
Date: Thu, 02 Feb 2017 15:43:02 +0000
Message-ID: <22348.rc99147359@nixpkgs.nixlore.dev>
In-Reply-To: <22348.rc98994261@nixpkgs.nixlore.dev>
References: <22348@nixpkgs.nixlore.dev> <22348.rc98994261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22348#discussion_r99147359
X-GitHub-Login: nand0p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/hologram-agent.nix b/nixos/modules/services/security/hologram-agent.nix
> @@ -0,0 +1,50 @@
> [...]
> +    boot.kernelModules = [ "dummy" ];
> +    systemd.services.hologram-agent = {
> +      description = "Provide EC2 instance credentials to machines outside of EC2";
> +      after       = [ "network.target" ];
> +      wantedBy    = [ "multi-user.target" ];
> +      preStart = ''
> +        /run/current-system/sw/bin/rm -fv /var/run/hologram.sock
> +        /run/current-system/sw/bin/ip addr add 169.254.169.254/32 dev dummy0 || true

I can verify networking.interfaces does not take when declared in config in the module:

>    networking.interfaces.dummy0 = {
>      ipAddress = "169.254.169.254";
>      prefixLength = 32;
>    };

I also tried unused physical device and secondary ip's with ":" syntax.  in all cases, i see the systemd unit file created, but not exec'd, so the [vitrual] device is not IP'd:

> building path(s) ‘/nix/store/ihlgckshi7ig1spdsyccl89b7yiy1an8-unit-network-addresses-enp2s0-1.service’
> building path(s) ‘/nix/store/ivjb7b3brz99aphn90xnkq1ac8rcv80f-unit-network-link-enp2s0-1.service’

Attempting to exec newly created systemd unit in `preStart` has no effect other than logging:

> the following new units were started: network-link-dummy0.service

The IP is not present on any device, so hologram-agent fails:

`[ERROR  ] 2017-02-02T10:26:39-05:00 (/tmp/nix-build-hologram-20170130-d20d1c3.drv-0/go/src/github.com/AdRoll/hologram/cmd/hologram-agent/main.go:77) Could not start up the metadata interface: listen tcp 169.254.169.254:80: bind: cannot assign requested address`

When IP'ing in `preStart` with `ip addr`, it works.
