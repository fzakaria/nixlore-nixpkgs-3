From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stage-1-init.sh failed with boot.initrd.network.enable
Date: Wed, 10 Oct 2018 15:56:39 +0000
Message-ID: <48160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48160
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I enable the "boot.initrd.network.enable" option the "nixos-rebuild switch" finished with this error:

```
checking syntax
/nix/store/plznk59z1gmk1lgd85bb7birwz3wx8a7-stage-1-init.sh: line 642: syntax error near unexpected token `('
/nix/store/plznk59z1gmk1lgd85bb7birwz3wx8a7-stage-1-init.sh: line 642: `    echo "stage 2 init script ($targetRoot/$stage2Init) not found"'
builder for '/nix/store/d6bi40iibsn8b7aj1hx3dyvbcr5sgbj3-stage-1-init.sh.drv' failed with exit code 2
cannot build derivation '/nix/store/0mpyc22lwdvp1z1kjf3d2ymi3flh994b-initrd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/scsr1by454j7miycxy9iak31jl24izjm-nixos-system-arc.px.io-18.09.811.c93665d4404.drv': 1 dependencies couldn't be built
error: build of '/nix/store/scsr1by454j7miycxy9iak31jl24izjm-nixos-system-arc.px.io-18.09.811.c93665d4404.drv' failed
```

### Steps to reproduce

enable the "boot.initrd.network.enable" option

## Technical details

An example from my configuration:

```
  boot.initrd.network = {
    enable = true;
    ssh = {
      enable = true;
      port = 2222; 
      hostDSSKey = /etc/dropbear_rsa_host_key;
      authorizedKeys = [''
ssh-rsa  XXXXX
      ''];
     };
     postCommands = ''
       echo "zfs load-key -a; killall zfs >> /root/.profile
     '';
   };
  boot.kernelParams = ["ip=:::::eno1:dhcp"];
  boot.kernel.sysctl = { "net.ipv4.ip_forward" = true; };
```

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.811.c93665d4404 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.811.c93665d4404"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48160
