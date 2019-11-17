From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-networkd: add DHCPServer test
Date: Sun, 17 Nov 2019 13:15:40 +0000
Message-ID: <73505.rc347135906@nixpkgs.nixlore.dev>
In-Reply-To: <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
References: <73505@nixpkgs.nixlore.dev> <73505.patch.0a49d329cb34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73505#discussion_r347135906
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-networkd-dhcpserver.nix b/nixos/tests/systemd-networkd-dhcpserver.nix
> @@ -0,0 +1,61 @@
> [...]
> +              DHCPServer = true;
> +              Address = "10.0.0.1/24";
> +            };
> +            dhcpServerConfig = {
> +              PoolOffset = 100;
> +              PoolSize = 1;
> +              # Workaround https://github.com/NixOS/nixpkgs/issues/73504
> +              EmitTimezone = false;

Do we want to wait for upstream to fix this in https://github.com/systemd/systemd/pull/14010#issuecomment-554738488 ? I'm afraid we might forget removing that line once it's fixed upstream…
