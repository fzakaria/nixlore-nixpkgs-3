From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual: Running Tests example fails
Date: Mon, 12 Apr 2021 03:24:24 +0000
Message-ID: <72902.c817452343@nixpkgs.nixlore.dev>
In-Reply-To: <72902@nixpkgs.nixlore.dev>
References: <72902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72902#issuecomment-817452343
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works on a system where i use qemu.

```
  # hypervisor virtualization
  virtualisation.libvirtd = {
    enable = true;
    qemuPackage = pkgs.qemu_kvm;
  };
```
Maybe that is a dependency and when VirtualBox is used, it does not work.
