From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: systemd hardening in NixOS
Date: Mon, 14 Dec 2026 19:50:32 +0000
Message-ID: <377827.c7711847947@nixpkgs.nixlore.dev>
In-Reply-To: <377827@nixpkgs.nixlore.dev>
References: <377827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/377827#issuecomment-7711847947
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214195032.XzIGNj6p-kMssuwUBc9Xe8lcnk0kObarD05_aozk3G0@z>

I attempted to sandbox `NetworkManager-dispatcher`, not sure if I did it wrong, but I don't think we should try sandboxing it. 

1. `nm-dispatcher` runs scripts in `/etc/NetworkManager/dispatcher.d` as root and spawns children with `KillMode=process` to support long running processes. Any sandboxing we add to `NetworkManager-dispatcher` would also apply to child processes.
2. `ProtectSystem=` breaks the module's own `02overridedns`, which rewrites `/etc/resolv.conf` ([networkmanager.nix#L64-L80](https://github.com/NixOS/nixpkgs/blob/cb2de84df401/nixos/modules/services/networking/networkmanager.nix#L64-L80)).
3. `PrivateDevices=` breaks TLP's `99tlp-rdw-nm`, which switches radios on and off ([tlp.nix#L112-L113](https://github.com/NixOS/nixpkgs/blob/cb2de84df401/nixos/modules/services/hardware/tlp.nix#L112-L113)).

That said, I'm not too familair with NetworkManager internals to see if these are things we can work around or not. 

Not to go too off topic, but personally, I would much rather see https://github.com/NixOS/nixpkgs/issues/10001 be completed so that I can move onto systemd-networkd instead of using NetworkManager.
