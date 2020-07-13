From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Mon, 13 Jul 2020 21:27:33 +0000
Message-ID: <74316.rc453943549@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r453943549
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nspawn-options.nix b/nixos/tests/systemd-nspawn-options.nix
> @@ -0,0 +1,98 @@
> [...]
> +          networking.useDHCP = false;
> +        };
> +      })
> +    ];
> +  };
> +in
> +
> +import ./make-test-python.nix ({ pkgs, ...} : {

Do you know why `nscd` inside the container breaks:

```
machine # [   13.949141] systemd-nspawn[786]: [  OK  ] Reached target Basic System.
machine # [   13.953850] systemd-nspawn[786]:          Starting Name Service Cache Daemon...
machine # [   13.960114] systemd-nspawn[786]:          Starting resolvconf update...
machine # [   13.982618] systemd-nspawn[786]: [FAILED] Failed to start Name Service Cache Daemon.
machine # [   13.984544] systemd-nspawn[786]: See 'systemctl status nscd.service' for details.
machine # [   13.988963] systemd-nspawn[786]: [  OK  ] Reached target Host and Network Name Lookups.
machine # [   13.992789] systemd-nspawn[786]: [  OK  ] Reached target User and Group Name Lookups.
machine # [   14.002572] systemd-nspawn[786]:          Starting Login Service...
machine # [   14.054966] systemd-nspawn[786]: [FAILED] Failed to start Login Service.
machine # [   14.057025] systemd-nspawn[786]: See 'systemctl status systemd-logind.service' for details.
machine # [   14.061889] systemd-nspawn[786]: [  OK  ] Stopped Login Service.
machine # [   14.068607] systemd-nspawn[786]:          Starting Login Service...
machine # [   14.094932] systemd-nspawn[786]: [  OK  ] Stopped Name Service Cache Daemon.
machine # [   14.101640] systemd-nspawn[786]:          Starting Name Service Cache Daemon...
machine # [   14.129406] systemd-nspawn[786]: [FAILED] Failed to start Name Service Cache Daemon.
machine # [   14.131745] systemd-nspawn[786]: See 'systemctl status nscd.service' for details.
machine # [   14.154355] systemd-nspawn[786]: [FAILED] Failed to start Login Service.
machine # [   14.156893] systemd-nspawn[786]: See 'systemctl status systemd-logind.service' for details.
machine # [   14.163836] systemd-nspawn[786]: [  OK  ] Stopped Login Service.
machine # [   14.178079] systemd-nspawn[786]:          Starting Login Service...
machine # [   14.243987] systemd-nspawn[786]: [  OK  ] Stopped Name Service Cache Daemon.
machine # [   14.249399] systemd-nspawn[786]:          Starting Name Service Cache Daemon...
machine # [   14.258114] systemd-nspawn[786]: [FAILED] Failed to start Login Service.
machine # [   14.261136] systemd-nspawn[786]: See 'systemctl status systemd-logind.service' for details.
```
