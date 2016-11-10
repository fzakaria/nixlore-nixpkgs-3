From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cjdns: Improving systemd unit description
Date: Thu, 10 Nov 2016 22:25:20 +0000
Message-ID: <20177.rc87499546@nixpkgs.nixlore.dev>
In-Reply-To: <20177.rc87498239@nixpkgs.nixlore.dev>
References: <20177@nixpkgs.nixlore.dev> <20177.rc87498239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20177#discussion_r87499546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -204,11 +204,28 @@ in
> [...]
> +      after = ["sleep.target" "network-online.target"];
> +
> +      script = 
> +        "
> +          ${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns.service
> +          ${config.systemd.package}/bin/systemctl restart cjdns.service
> +        ";
> +      postStop = "${config.systemd.package}/bin/systemctl systemctl reset-failed cjdns-restart.service";

I also think `reset-failed` is not needed: `StartLimitInterval = 0` in the other unit already does the job - so it will restart on its own eventually when it crashed. I first thought why the hack `restart` is needed at all for cjdns but apparently this is compliant with upstream:

https://github.com/cjdelisle/cjdns/blob/master/contrib/systemd/cjdns-resume.service
