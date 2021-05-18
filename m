From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd|filesystems: mount and evacuate /sys/fs/pstore using systemd-pstore
Date: Tue, 18 May 2021 12:54:23 +0000
Message-ID: <85073.c843145708@nixpkgs.nixlore.dev>
In-Reply-To: <85073@nixpkgs.nixlore.dev>
References: <85073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85073#issuecomment-843145708
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting my system configuration it does look like this PR broke something. The error messages I get from switching are: 

```
warning: the following units failed: mount-pstore.service

● mount-pstore.service
     Loaded: loaded (/nix/store/...-unit-mount-pstore.service/mount-pstore.service; enabled; vendor preset: enabled)
     Active: failed (Result: exit-code) since Tue 2021-05-18 08:48:56 EDT; 1s ago
    Process: 40869 ExecStart=/nix/store/...-util-linux-2.36.2-bin/bin/mount -t pstore -o nosuid,noexec,nodev pstore /sys/fs/pstore (code=exited, status=32)
   Main PID: 40869 (code=exited, status=32)
         IP: 0B in, 0B out
        CPU: 1ms

May 18 08:48:56 albatross systemd[1]: Starting mount-pstore.service...
May 18 08:48:56 albatross mount[40869]: mount: /sys/fs/pstore: pstore already mounted on /sys/fs/pstore.
May 18 08:48:56 albatross systemd[1]: mount-pstore.service: Main process exited, code=exited, status=32/n/a
May 18 08:48:56 albatross systemd[1]: mount-pstore.service: Failed with result 'exit-code'.
May 18 08:48:56 albatross systemd[1]: Failed to start mount-pstore.service.
```
