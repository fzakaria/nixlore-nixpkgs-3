From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gdm/gnome3 insists on starting an ssh-agent
Date: Tue, 16 Jun 2015 04:35:47 +0000
Message-ID: <8351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8351
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

in my configuration.nix, `services.xserver.startGnuPGAgent = true;` and `programs.ssh.startAgent = false;`. Still, gnome3 keeps on creating ssh agents. The following shows a tree of processes. From that, it is clear that gdm ultimately starts an ssh-agent. How can I deactivate that please?

```
  root        868  1        0.0  0.1  06:19 00:00 /nix/store/0rmgj7lpf9c4qw9rqhxqc15ryk2933pq-gdm-3.14.2/bin/gdm
  root       1181   2       0.0  0.1  06:19 00:00 gdm-session-worker\ [pam/gdm-password]
  cassou     1591    3      0.0  0.0  06:20 00:00 /bin/sh /nix/store/vpym9dspnrs1yjr8adi8swwawpcwjfly-xsession gnome3
  cassou     1608     4     0.0  0.0  06:20 00:00 /run/current-system/sw/bin/ssh-agent -- /nix/store/vpym9dspnrs1yjr8adi8swwawpcwjfly-xsession gnome3
```

@lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8351
