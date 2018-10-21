From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Containers with unified cgroup hierarchy are broken on 18.09
Date: Sun, 21 Oct 2018 20:13:07 +0000
Message-ID: <48749.c431700134@nixpkgs.nixlore.dev>
In-Reply-To: <48749@nixpkgs.nixlore.dev>
References: <48749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48749#issuecomment-431700134
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can now reproduce without `nixos-container` using just `systemd`'s upstream  `systemd-nspawn@.service`.    This means this is an upstream issue. I will file an issue with them:

```
mkdir -p /var/lib/machines
nix-shell -p debootstrap
sudo debootstrap jessie /var/lib/machines/jessie
```

Add the following line to your config:
```
systemd.services."systemd-nspawn@".postStart = "echo hey";
```

Then:

```
sudo systemctl start systemd-nspawn@jessie
sudo journalctl -xefu systemd-nspawn@jessie
```

And  it breaks:
```
Oct 21 22:07:11 ryzen systemd[25618]: systemd-nspawn@jessie.service: Failed to attach to cgroup /machine.slice/systemd-nspawn@jessie.service: Device or resource busy
Oct 21 22:07:11 ryzen systemd[25618]: systemd-nspawn@jessie.service: Failed at step CGROUP spawning /nix/store/flkkv70pc1sg5zfag05hq3pc60n75yxj-unit-script-systemd-nspawn_-post-start: Device or resource busy

```
