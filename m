From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq nixos: make sure it always runs
Date: Thu, 12 Oct 2017 00:45:53 +0000
Message-ID: <30319.rc144171887@nixpkgs.nixlore.dev>
In-Reply-To: <30319.rc144048512@nixpkgs.nixlore.dev>
References: <30319@nixpkgs.nixlore.dev> <30319.rc144048512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30319#discussion_r144171887
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnsmasq.nix b/nixos/modules/services/networking/dnsmasq.nix
> @@ -101,10 +101,12 @@ in
>            BusName = "uk.org.thekelleys.dnsmasq";
>            ExecStart = "${dnsmasq}/bin/dnsmasq -k --enable-dbus --user=dnsmasq -C ${dnsmasqConf}";
>            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +          PrivateTmp = true;
> +          ProtectSystem = true;
> +          ProtectHome = true;
> +          Restart = "always";

In general I think ```Restart = "on-failure";``` should be applied but as ```dnsmasq``` is a pretty critical piece of infrastructure, it should probably be running the whole time even if manually shut down.

You can very easily argue though that this is a policy we shouldn't be setting for our users.

Would you feel more comfortable if I made that a configuration setting?
