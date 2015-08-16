From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirtd service sometimes fail immediately after system update
Date: Sun, 16 Aug 2015 09:14:59 +0000
Message-ID: <9266.c131506503@nixpkgs.nixlore.dev>
In-Reply-To: <9266@nixpkgs.nixlore.dev>
References: <9266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9266#issuecomment-131506503
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concidered that. But there is a --no-block option for systemctl, indicating that the default is to block. Using --no-block reduces a `systemctl restart libvirtd` operation from ~0.5 seconds down to 20 ms. Further, the journal output for libvirtd service while restarting it shows that the whole thing completes within one second:

```
Aug 16 11:03:33 mini systemd[1]: Stopping Libvirt Virtual Machine Management Daemon...
Aug 16 11:03:33 mini systemd[1]: Starting Libvirt Virtual Machine Management Daemon...
Aug 16 11:03:33 mini dnsmasq[5287]: read /etc/hosts - 13862 addresses
Aug 16 11:03:33 mini dnsmasq[5287]: read /var/lib/libvirt/dnsmasq/default.addnhosts - 0 addresses
Aug 16 11:03:33 mini dnsmasq-dhcp[5287]: read /var/lib/libvirt/dnsmasq/default.hostsfile
Aug 16 11:03:33 mini systemd[1]: Started Libvirt Virtual Machine Management Daemon.
```

But I do find it a bit odd that restarting libvirtd takes less than one second. I would have guessed it took longer.

Wait... there is also the "libvirt-guests" service involved here. (That service probably takes longer to start.) Looking at the "nixos-rebuild switch" output from above, I see `NOT restarting the following changed units: ... 
libvirt-guests.service`. That might be a clue.
