From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Tue, 30 Jul 2019 22:58:36 +0000
Message-ID: <59179.rc308978621@nixpkgs.nixlore.dev>
In-Reply-To: <59179.rc294088496@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev> <59179.rc294088496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#discussion_r308978621
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/cassandra.nix b/nixos/tests/cassandra.nix
> @@ -1,67 +1,109 @@
> [...]
>      };
> -  nodeCfg = extra: {pkgs, config, ...}:
> +  nodeCfg = ipAddress: extra: {pkgs, config, ...}:
>      { environment.systemPackages = [ testPackage ];
> -      networking.firewall.enable = false;
> -      services.cassandra = cassandraCfg // extra;
> +      networking = {
> +        firewall.allowedTCPPorts = [ 7000 7199 9042 ];

Good idea, see #65616
