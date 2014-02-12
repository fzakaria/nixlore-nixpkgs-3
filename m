From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Networkmanager fails to start on boot
Date: Wed, 12 Feb 2014 10:17:46 +0000
Message-ID: <1720.c34855461@nixpkgs.nixlore.dev>
In-Reply-To: <1720@nixpkgs.nixlore.dev>
References: <1720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1720#issuecomment-34855461
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a failure to start NetworkManager too, and I think it might be because of:

```
Feb 12 09:43:31 nixos dbus-daemon[1676]: dbus[1676]: [system] Activating via systemd: service name='org.freedesktop.NetworkManager' unit='dbus-org.freedesktop.NetworkManager.service'
Feb 12 09:43:31 nixos dbus-daemon[1676]: dbus[1676]: [system] Activation via systemd failed for unit 'dbus-org.freedesktop.NetworkManager.service': Unit dbus-org.freedesktop.NetworkManager.service failed to load: No such file or directory. See system logs and 'systemctl status dbus-org.freedesktop.NetworkManager.service' for details.
```

It seems that the `networkmanager` expression installs stuff directly into `/etc/systemd/system`, which I think is a bit odd - I would expect that directory to be managed entirely through `config.systemd.services`.

However, 0.9.8.4 had the same `NetworkManager.service`, so I'm not convinced this is necessarily the root cause of the problem.
