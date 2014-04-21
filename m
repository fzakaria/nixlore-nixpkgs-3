From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] switch-to-configuration.pl: Interact via DBus
Date: Mon, 21 Apr 2014 22:26:37 +0000
Message-ID: <1665.c40984249@nixpkgs.nixlore.dev>
In-Reply-To: <1665@nixpkgs.nixlore.dev>
References: <1665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1665#issuecomment-40984249
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've `nixos-rebuild switch` from old master to new master (3b93b7bfe6bc992c4 + #2344)

```
updating GRUB 2 menu...
stopping the following units: .......(including dbus)................. 
org.freedesktop.DBus.Error.Disconnected: Connection is closed
```

Then dbus was dead. I could `systemctl start dbus` and it was alive. Doing switch and got the same problem as above.
Then I `nixos-rebuild boot`, rebooted and it worked fine. Did a `nixos-rebuild switch` and:

```
updating GRUB 2 menu...
stopping the following units: local-fs.target, network-interfaces.target, remote-fs.target
NOT restarting the following units: display-manager.service
activating the configuration...
setting up /etc...
restarting the following units: polkit.service
no introspection data available for method 'Restart' in object '/org/freedesktop/systemd1', and object is not cast to any interface at /nix/store/5v9f24b4kr0pxg5afbbskr0hk830nssl-perl-Net-DBus-1.0.0/lib/perl5/site_perl/5.16.3/x86_64-linux-thread-multi/Net/DBus/RemoteObject.pm line 405.
```
