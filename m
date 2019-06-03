From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 03 Jun 2019 17:19:15 +0000
Message-ID: <62101.rc289949954@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc289297748@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc289297748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r289949954
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -0,0 +1,19 @@
> [...]
> +  options = {
> +    services.throttled = {
> +      enable = mkEnableOption "fix for Intel CPU throttling";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.throttled ];

Hm, I'm confused:
```
michael@clipper:~/projects/forks/nixpkgs ❯ systemctl cat lenovo_fix                                                      fix/redshift-geoclue | clean
# /nix/store/63kmhns86s282p3h46nif3agcrykl2j6-throttled-0.6/lib/systemd/system/lenovo_fix.service
[Unit]
Description=Stop Intel throttling 

[Service]
Type=simple
ExecStart=/nix/store/63kmhns86s282p3h46nif3agcrykl2j6-throttled-0.6/bin/lenovo_fix.py
# Setting PYTHONUNBUFFERED is necessary to see the output of this service in the journal
Environment=PYTHONUNBUFFERED=1
StandardOutput=syslog
StandardError=syslog

[Install]
WantedBy=multi-user.target
```
It looks like it already has `WantedBy`? And I'm pretty sure I didn't explicitly enable it but it's started for me.
