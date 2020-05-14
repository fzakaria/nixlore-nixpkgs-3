From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd: missing systemd units proc-sys-fs-binfmt_misc.mount
Date: Thu, 14 May 2020 08:25:13 +0000
Message-ID: <87687.c628477732@nixpkgs.nixlore.dev>
In-Reply-To: <87687@nixpkgs.nixlore.dev>
References: <87687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87687#issuecomment-628477732
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @datafoo Can you see if #87742 fixes this for you? You might want to reboot, to make sure the mount isn't active.

Yes, it fixes the problem:
```
$ nixops --version
NixOps 1.7

$ nixops info -d mydeployment 
[…]
Nix path: -I nixpkgs=https://github.com/flokli/nixpkgs/archive/e6b15128b110e537775e9be2d8de28b8c047f4c4.tar.gz
[…]

$ nixops show-option -d mydeployment myserver systemd.services.systemd-binfmt.wants
error: attribute 'systemd-binfmt' in selection path 'nodes.myserver.config.systemd.services.systemd-binfmt.wants' not found
error: evaluation of the deployment specification failed

$ nixops show-option -d mydeployment myserver systemd.additionalUpstreamSystemUnits
[ "systemd-timesyncd.service" "emergency.target" "emergency.service" ]

$ nixops show-option -d mydeployment myserver boot.binfmt.registrations
{ }

$ nixops check -d mydeployment
Machines state:
+----------+--------+-----+-----------+----------+----------------+-------+-------+
| Name     | Exists | Up  | Reachable | Disks OK | Load avg.      | Units | Notes |
+----------+--------+-----+-----------+----------+----------------+-------+-------+
| myserver | Yes    | Yes | Yes       | N/A      | 0.02 0.12 0.06 |       |       |
+----------+--------+-----+-----------+----------+----------------+-------+-------+
Non machines resources state:
+------+--------+
| Name | Exists |
+------+--------+
+------+--------+
```

> Also, do you use any binfmt stuff?

I do not think so. I am not familiar with binfmt.
