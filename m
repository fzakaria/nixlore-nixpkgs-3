From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add support for global LXC config files
Date: Sat, 18 Oct 2014 03:11:53 +0000
Message-ID: <4573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4573
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds basic configuration of global LXC configuration parameters through the config files
- `/etc/lxc/lxc.conf`
- `/etc/lxc/default.conf`
- `/etc/lxc/lxc-usernet`

Configuration example:

```
{
  virtualisation = {
    lxc.enable = true;
    lxc.defaultConfig = ''
      lxc.network.type = veth
      lxc.network.link = virbr0
      lxc.network.flags = up
    '';
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4573
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
