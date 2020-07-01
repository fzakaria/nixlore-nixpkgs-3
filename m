From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Wed, 01 Jul 2020 09:15:53 +0000
Message-ID: <84105.c652299313@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-652299313
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can also use this:
> 
> ```
> {
>   boot.kernelParams = [
>     "console=ttyS0,115200"
>     "console=tty1"
>   ];
> }
> ```
> 
> Required systemd unit will start automatically.
> If you want to see boot log in serial console `"console=ttyS0,115200"` should be after `"console=tty1"`.

This doesn't work for me. I'm running a NixOS VM via `virsh` and this would be needed for `virsh console nixosvm` to work. The need arises from the VM also having LUKS active. So, while I could use `virt-viewer` to enter the LUKS passphrase, I think using `virsh console` would be more straightforward, but for that the `serial-getty@ttys0.service` needs to start on the VM, but the systemd unit is not generated even though I have the above suggested in the VM's `configuration.nix`. The VM is running `20.03`.
