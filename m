From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdadm services are missing
Date: Thu, 07 Dec 2017 22:47:36 +0000
Message-ID: <31840.c350118298@nixpkgs.nixlore.dev>
In-Reply-To: <31840@nixpkgs.nixlore.dev>
References: <31840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31840#issuecomment-350118298
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There actually are some mdadm services in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/tasks/swraid.nix. They seem to be incomplete copies from upstream. For example, we lack the monitoring service and the service that starts raid arrays even if they're degraded.

For now I use this workaround:

```
  # Run array, even if degraded (hardcoded hack.. better use upstream systemd unit).
  boot.initrd.preLVMCommands = ''
    mdadm --run /dev/md127
  '';

  # Upstream also has a service like this, but it's not in NixOS yet.
  systemd.services.raid-monitor = {
    description = "Mdadm Raid Monitor";
    wantedBy = [ "multi-user.target" ];
    after = [ "postfix.service" ];
    serviceConfig.ExecStart = "${pkgs.mdadm}/bin/mdadm --monitor --scan";
  };

  environment.etc."mdadm.conf".text = ''
    MAILADDR root
  '';
```

One problem I found is that upstream units/services depends on systemd for assembling arrays etc. NixOS starts systemd _after_ it has found the rootfs. So if your rootfs is on a raid array, ... well :-)
