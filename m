From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: the default virtual network cannot be removed
Date: Tue, 20 Jul 2021 20:53:13 +0000
Message-ID: <73418.c883701022@nixpkgs.nixlore.dev>
In-Reply-To: <73418@nixpkgs.nixlore.dev>
References: <73418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73418#issuecomment-883701022
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Caused by this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/libvirtd.nix#L194

Also, much nicer workaround:
```nix
{
  systemd.services.libvirtd-config.script = lib.mkAfter ''
    rm /var/lib/libvirt/qemu/networks/autostart/default.xml
  '';
}
```
