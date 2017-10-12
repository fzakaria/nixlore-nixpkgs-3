From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq nixos: make sure it always runs
Date: Thu, 12 Oct 2017 05:48:03 +0000
Message-ID: <30319.rc144198876@nixpkgs.nixlore.dev>
In-Reply-To: <30319.rc144048512@nixpkgs.nixlore.dev>
References: <30319@nixpkgs.nixlore.dev> <30319.rc144048512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30319#discussion_r144198876
X-GitHub-Login: Mic92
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

I don't think this needs to be configurable:

```
systemd.services.dnsmasq.serviceConfig.Restart = "always";
```

is simple enough.
Under which circumstances dnsmasq shuts down itself gracefully, when it should not? Sounds like the bug is somewhere else?
