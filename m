From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Sun, 28 Apr 2024 18:39:01 +0000
Message-ID: <49415.c2081595104@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-2081595104
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep encountering this; posting a concrete situation again, this time with the `nebula` VPN service (and a timer that starts a service that `requires` `nebula@servers.service`):

```
updating GRUB 2 menu...
stopping the following units: my-server.service, nebula@servers.service
Job for nebula@servers.service canceled.
activating the configuration...
warning: user ‘postgres’ has unknown group ‘postgres’
setting up /etc...
reloading user units for root...
setting up tmpfiles
reloading the following units: dbus.service
starting the following units: my-server.service, nebula@servers.service
activation finished successfully
```

Here we see again: `Job for nebula@servers.service canceled.`
