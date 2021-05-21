From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Fri, 21 May 2021 10:38:18 +0000
Message-ID: <85073.c845857728@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-845857728
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It affected me on unstable and master. On `nixos-rebuild switch`:
```
● mount-pstore.service
     Loaded: loaded (/nix/store/rszfkvs6jjz6xi2016n48aay23a5n75m-unit-mount-pstore.service/mount-pstore.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Fri 2021-05-21 07:28:55 -03; 155ms ago
    Process: 77852 ExecStart=/nix/store/5kw5x24rbwv8gp2mgr75vd0i4nkp2zvz-util-linux-2.36.2-bin/bin/mount -t pstore -o nosuid,noexec,nodev pstore /sys/fs/pstore (code=exited, status=32)
   Main PID: 77852 (code=exited, status=32)
         IP: 0B in, 0B out
        CPU: 10ms

mai 21 07:28:55 k1 systemd[1]: Starting mount-pstore.service...
mai 21 07:28:55 k1 mount[77852]: mount: /sys/fs/pstore: pstore already mounted on /sys/fs/pstore.
mai 21 07:28:55 k1 systemd[1]: mount-pstore.service: Main process exited, code=exited, status=32/n/a
mai 21 07:28:55 k1 systemd[1]: mount-pstore.service: Failed with result 'exit-code'.
mai 21 07:28:55 k1 systemd[1]: Failed to start mount-pstore.service.
warning: error(s) occurred while switching to the new configuration
```

Tried workaround: `systemd.services.mount-pstore.enable = false;`
It silenced error messages but on reactivation it reappeared.

Shouldn't  a new issue be opened to track this? This PR is merged and we have an issue.
