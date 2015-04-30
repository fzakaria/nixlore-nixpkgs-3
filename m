From: "jtbuchanan" <jtbuchanan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.rsyslogd.enable = true causes rebuild to fail (hvm instances)
Date: Thu, 30 Apr 2015 00:09:03 +0000
Message-ID: <7634.c97618194@nixpkgs.nixlore.dev>
In-Reply-To: <7634@nixpkgs.nixlore.dev>
References: <7634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7634#issuecomment-97618194
X-GitHub-Login: jtbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On AWS
14.12.626.b0d594c (Caterpillar)

nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
activating the configuration...
setting up /etc...
warning: the following units failed: syslog.service

syslog.service - Syslog Daemon
   Loaded: loaded (/nix/store/s24qsl38yff4qnffwp8k6bmgdmw61h7b-unit-syslog.service/syslog.service)
   Active: failed (Result: exit-code) since Thu 2015-04-30 02:03:43 CEST; 17ms ago
  Process: 32461 ExecStart=/nix/store/fn9j761b6d3cwa66zny7av60mhdxdnjn-rsyslog-7.6.3/sbin/rsyslogd -f /nix/store/fkcalrlv3dlanpl1ahfx25yx5m6va14a-syslog.conf -n (code=exited, status=1/FAILURE)
  Process: 32456 ExecStartPre=/nix/store/wc472nw0kyw0iwgl6352ii5czxd97js2-coreutils-8.23/bin/mkdir -p /var/spool/rsyslog (code=exited, status=0/SUCCESS)
 Main PID: 32461 (code=exited, status=1/FAILURE)

Apr 30 02:03:43 ip-_-_-_-_.eu-west-1.compute.internal systemd[1]: Started Syslog Daemon.
Apr 30 02:03:43 ip-_-_-_-_.eu-west-1.compute.internal systemd[1]: syslog.service: main process exited, code=exited, status=1/FAILURE
Apr 30 02:03:43ip-_-_-_-_.eu-west-1.compute.internal systemd[1]: Unit syslog.service entered failed state.
Apr 30 02:03:43 ip-_-_-_-_.eu-west-1.compute.internal systemd[1]: syslog.service failed.
warning: error(s) occured while switching to the new configuration

Thank you for your help
