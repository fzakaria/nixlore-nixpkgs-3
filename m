From: "klntsky" <klntsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] create_ap: init at 0.4.6
Date: Thu, 24 Jan 2019 12:02:51 +0000
Message-ID: <54000.rc250577829@nixpkgs.nixlore.dev>
In-Reply-To: <54000.rc250378843@nixpkgs.nixlore.dev>
References: <54000@nixpkgs.nixlore.dev> <54000.rc250378843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54000#discussion_r250577829
X-GitHub-Login: klntsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/create_ap.nix b/nixos/modules/services/networking/create_ap.nix
> @@ -0,0 +1,141 @@
> [...]
> +                  "sys-subsystem-net-devices-${cfg.internet-iface}.device" ];
> +      serviceConfig = {
> +        Type="simple";
> +        KillSignal="SIGINT";
> +        Restart="on-failure";
> +        RestartSec=5;
> +        ExecStart = "${pkgs.create_ap}/bin/create_ap --config ${configFile}";
> +      };

Sadly, it isn't quite easy: the script checks the user id.

```bash
if [[ $(id -u) -ne 0 ]]; then
    echo "You must run it as root." >&2
    exit 1
fi
```

https://github.com/oblique/create_ap/blob/016fd2b38f87d56344b87b588a6c887628884482/create_ap#L1270

I can dedicate some more time to patching it, though, if running as a separate user is required.
