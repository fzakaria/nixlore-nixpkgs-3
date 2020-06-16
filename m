From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd ssh: cp: cannot stat '/etc/secrets/initrd/ssh_host_ed25519_key': No such file or directory
Date: Tue, 16 Jun 2020 12:05:24 +0000
Message-ID: <84976.c644720888@nixpkgs.nixlore.dev>
In-Reply-To: <84976@nixpkgs.nixlore.dev>
References: <84976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84976#issuecomment-644720888
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sjau  Could you explain, how to work around that problem? I think I am missing something.
I am getting a similar error when trying to set up a new system on nixos-unstable on a remote server with
```nix
# I have to use a system without efi support
boot.loader.grub.enable = true;
boot.loader.grub.version = 2;
boot.loader.grub.efiSupport = false;
...
boot.initrd.network = {
  enable = true;
  ssh = {
    enable = true;
    port = 2222;
    hostKeys = [
      ./boot_ssh_host_ed25519_key
      ./boot_ssh_host_rsa_key
    ];
...
};
```

when running `nixos-install` I get

```
updating GRUB 2 menu...
cp: cannot stat '/mnt/etc/nixos/boot_ssh_host_ed25519_key': No such file or directory
failed to create initrd secrets
```

Edit: I installed 20.03 first, then updated to unstable and was able to build it, placing a copy of the keys everywhere it complained about, eg `cp: cannot stat '/mnt/etc/nixos/boot_ssh_host_rsa_key': No such file or directory`
I think now I get the issue somewhat, that secrets of every generation are recreated on each build
