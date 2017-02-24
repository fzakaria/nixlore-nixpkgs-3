From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-vconsole-setup.service seems to get started after every switch
Date: Fri, 24 Feb 2017 16:19:46 +0000
Message-ID: <23118.c282333432@nixpkgs.nixlore.dev>
In-Reply-To: <23118@nixpkgs.nixlore.dev>
References: <23118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23118#issuecomment-282333432
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ systemctl status systemd-vconsole-setup
● systemd-vconsole-setup.service - Setup Virtual Console
   Loaded: loaded (/nix/store/lm7y21wfj79bh0vcyd8rc9bf2lrpcbsf-systemd-232/example/systemd/system/systemd-vconsole-setup.service; enabled; vendor preset: enabled)
  Drop-In: /nix/store/8bcslnycas9aqi8avy2crca8z83pirnj-system-units/systemd-vconsole-setup.service.d
           └─overrides.conf
   Active: inactive (dead) since Thu 2017-02-23 20:26:22 UTC; 19h ago
     Docs: man:systemd-vconsole-setup.service(8)
           man:vconsole.conf(5)
  Process: 5008 ExecStart=/nix/store/lm7y21wfj79bh0vcyd8rc9bf2lrpcbsf-systemd-232/lib/systemd/systemd-vconsole-setup /dev/tty1 (code=exited, status=0/SUCCESS)
 Main PID: 5008 (code=exited, status=0/SUCCESS)

Feb 23 20:26:22 hostname systemd[1]: Starting Setup Virtual Console...
Feb 23 20:26:22 hostname systemd[1]: Started Setup Virtual Console.
```

```
$ journalctl -u systemd-vconsole-setup
-- Logs begin at Thu 2017-02-23 19:51:54 UTC, end at Thu 2017-02-23 20:26:22 UTC. --
Feb 23 19:51:59 hostname systemd[1]: Started Setup Virtual Console.
Feb 23 19:53:36 hostname systemd[1]: Starting Setup Virtual Console...
Feb 23 19:53:36 hostname systemd[1]: Started Setup Virtual Console.
Feb 23 20:17:37 hostname systemd[1]: Starting Setup Virtual Console...
Feb 23 20:17:37 hostname systemd[1]: Started Setup Virtual Console.
Feb 23 20:26:05 hostname systemd[1]: Starting Setup Virtual Console...
Feb 23 20:26:06 hostname systemd[1]: Started Setup Virtual Console.
Feb 23 20:26:22 hostname systemd[1]: Starting Setup Virtual Console...
Feb 23 20:26:22 hostname systemd[1]: Started Setup Virtual Console.
```
