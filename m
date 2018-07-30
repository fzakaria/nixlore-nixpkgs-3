From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iperf: Init the module
Date: Mon, 30 Jul 2018 22:36:43 +0000
Message-ID: <44134.rc206344389@nixpkgs.nixlore.dev>
In-Reply-To: <44134.rc205930451@nixpkgs.nixlore.dev>
References: <44134@nixpkgs.nixlore.dev> <44134.rc205930451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44134#discussion_r206344389
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iperf.nix b/nixos/modules/services/networking/iperf.nix
> @@ -0,0 +1,92 @@
> [...]
> +        Type = "simple";
> +        Restart = "on-failure";
> +        RestartSec = 2;
> +        DynamicUser = true;
> +        RuntimeDirectory = "iperf3";
> +        PIDFile = "/run/iperf3/iperf.pid";
> +        PrivateDevices = true;
> +        CapabilityBoundingSet = "";

From `systemd.exec(5)`:

> If this option is not used, the capability bounding set is not modified on process execution, hence no limits on the capabilities of the process are enforced.

and:

> If the empty string is assigned to this option, the bounding set is reset to the empty capability set, and all prior settings have no effect.
