From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NVIDIA freezes if xserver is not running
Date: Sat, 29 Feb 2020 09:55:34 +0000
Message-ID: <81359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81359
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to setup a server with a GPU for my computations.
I am using this server remotely.

If I install nvidia using the settings
```
nixpkgs.config.allowUnfree = true;
services.xserver.videoDrivers = [ "nvidia" ];
```

And then run
```
nvidia-smi
```

I get a proper output but then the console freezes. I can open a new ssh connection so it does seem like the server crashes though.

If I setup with xserver enabled like this:
```
nixpkgs.config.allowUnfree = true;
services.xserver.enable = true;
services.xserver.layout = "fr";
services.xserver.xkbOptions = "eurosign:e";
services.xserver.videoDrivers = [ "nvidia" ];
```

then everything works fine, nothing hangs and I can use other GPU related processes like PyTorch.

**To Reproduce**
Steps to reproduce the behavior:
1. On unstable channel
2. Set the `/etc/nixos/configuration.nix` as described above.

**Expected behavior**
`nvidia-smi` and other GPU related processes should not hang.

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.22, NixOS, 20.09pre215024.e97dfe73bba (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre215024.e97dfe73bba"`
 - channels(arsleust): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81359
