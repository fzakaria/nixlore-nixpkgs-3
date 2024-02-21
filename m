From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.ssh not working after 19.09 upgrade
Date: Wed, 21 Feb 2024 15:18:58 +0000
Message-ID: <72048.c1956916213@nixpkgs.nixlore.dev>
In-Reply-To: <72048@nixpkgs.nixlore.dev>
References: <72048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72048#issuecomment-1956916213
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently hitting this issue and don't know how to debug or solve this. This is the config of my virtual machine:

``` 
  boot = {
    kernelParams = [ "ip=10.25.0.2::10.25.0.1:255.255.255.0:sshpicloud:enp1s0:off" ];
    initrd = {
      availableKernelModules = [ "virtio_net" ];
      network = {
        enable = true;
        ssh = {
          enable = true;
          port = 22;
          shell = "/bin/cryptsetup-askpass";
	 authorizedKeys = [ "ssh-rsa AAAAB3Nza****tYSG7BL onny@36c3nixos" ];
          hostKeys = [ "/etc/secrets/initrd/ssh_host_ed25519_key" ];
        };
      };
    };
  };
```

i get `root@10.25.0.2: Permission denied (publickey).`

my rootfs is bcachefs encrypted but this shouldn't matter at this stage?
