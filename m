From: "VykosMolt" <VykosMolt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/supplicant: start LAN instances for wired interfaces
Date: Sun, 20 Sep 2026 10:45:40 +0000
Message-ID: <560660.c5749312076@nixpkgs.nixlore.dev>
In-Reply-To: <560660@nixpkgs.nixlore.dev>
References: <560660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560660#issuecomment-5749312076
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260920104540.Vb-E7nRc8NFubPJNFyLtiDIbWTq8YEi_5BxpSsZ9nhE@z>

Then neither of those is it, agreed. I also ruled out the one thing the VM test could not see: test VMs force `usePredictableInterfaceNames = false`, so the rule had never been run against a renamed interface. With it forced back on, the renamed NIC still gets its instance:
```
E: INTERFACE=enp0s2
E: SYSTEMD_WANTS=supplicant-lan@enp0s2.service
supplicant-lan@enp0s2.service  loaded active running  Supplicant LAN enp0s2
```
So I can't reproduce it on virtio, and I need to see what udev does on your machine. These three tell a rule that never matched apart from an instance that started and died:
```
udevadm info /sys/class/net/<iface> | grep -E 'DEVTYPE|SYSTEMD_WANTS|TAGS'
udevadm test -a add /sys/class/net/<iface> 2>&1 | grep -i supplicant
systemctl status 'supplicant-lan@*'
```
If `SYSTEMD_WANTS` is missing, the match is wrong for your NIC and the first command will show why (my guess would be a driver that sets `DEVTYPE`). If it is there, the unit log has the answer.

It would also help to run the branch itself rather than the snippet: since 09-15 it carries a second commit that re-triggers the rules after a rebuild, which the snippet doesn't have.
