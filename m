From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests: add systemd-networkd-ipv6-prefix-delegation
Date: Fri, 01 May 2020 14:44:11 +0000
Message-ID: <86471.rc418572521@nixpkgs.nixlore.dev>
In-Reply-To: <86471.rc418567388@nixpkgs.nixlore.dev>
References: <86471@nixpkgs.nixlore.dev> <86471.rc418567388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86471#discussion_r418572521
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix b/nixos/tests/systemd-networkd-ipv6-prefix-delegation.nix
> @@ -0,0 +1,298 @@
> [...]
> +      systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
> +      networking = {
> +        useNetworkd = true;
> +        useDHCP = false;
> +      };
> +
> +      # make the network-online target a requirement, we wait for it in our test script
> +      systemd.targets.network-online.wantedBy = [ "multi-user.target" ];

See the previous comment. The bare minimum system has no dependency on the `network-online.target` without this line. We must pull it in somehow. We could also create a useless unit or start it manually.. but that sounds even worse.
