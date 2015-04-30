From: "rbvermaa" <rbvermaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.rsyslogd.enable = true causes rebuild to fail (hvm instances)
Date: Thu, 30 Apr 2015 14:14:19 +0000
Message-ID: <7634.c97811974@nixpkgs.nixlore.dev>
In-Reply-To: <7634@nixpkgs.nixlore.dev>
References: <7634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7634#issuecomment-97811974
X-GitHub-Login: rbvermaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtbuchanan I have tried to reproduce the issue on EC2 ami ami-0126a576 in eu-west-1.

```
[root@ip-10-86-12-74:/etc/nixos]# nixos-version
14.12.626.b0d594c (Caterpillar)

[root@ip-10-86-12-74:/etc/nixos]# cat configuration.nix
{ modulesPath, ...}:
{
  imports = [ "${modulesPath}/virtualisation/amazon-config.nix" ];
  services.journald.rateLimitBurst = 0;
  services.rsyslogd.enable = true;
}

[root@ip-10-86-12-74:/etc/nixos]# status syslog --full
● syslog.service - Syslog Daemon
   Loaded: loaded (/nix/store/s24qsl38yff4qnffwp8k6bmgdmw61h7b-unit-syslog.service/syslog.service)
   Active: active (running) since Thu 2015-04-30 16:10:00 CEST; 6min ago
  Process: 7443 ExecStartPre=/nix/store/wc472nw0kyw0iwgl6352ii5czxd97js2-coreutils-8.23/bin/mkdir -p /var/spool/rsyslog (code=exited, status=0/SUCCESS)
 Main PID: 7457 (rsyslogd)
   CGroup: /system.slice/syslog.service
           └─7457 /nix/store/fn9j761b6d3cwa66zny7av60mhdxdnjn-rsyslog-7.6.3/sbin/rsyslogd -f /nix/store/fkcalrlv3dlanpl1ahfx25yx5m6va14a-syslog.conf -n

Apr 30 16:10:00 ip-10-86-12-74.eu-west-1.compute.internal systemd[1]: Started Syslog Daemon.
```

Could you try to rerun the nixos-rebuild switch and see if it is persistent? Perhaps there is a race condition somewhere.
