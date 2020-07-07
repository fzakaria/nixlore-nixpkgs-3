From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to enable serial console tty
Date: Tue, 07 Jul 2020 12:00:18 +0000
Message-ID: <84105.c654806968@nixpkgs.nixlore.dev>
In-Reply-To: <84105@nixpkgs.nixlore.dev>
References: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105#issuecomment-654806968
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @flokli. I'm sorry for mixing those two things up. I'll elaborate a bit. I was under the impression that adding `boot.kernelParams` to the VM's configuration would allow me to execute `virsh console` on the host to access the VM's console and enter the LUKS passphrase to allow the VM to finish its boot. After I added `boot.kernelParams` I rebuilt the VM and rebooted it, `virsh console` would not give me a console into the VM. So I entered the passphrase via `virt-viewer` and checked `virsh console` but I would still not get anything back from the console once the boot completed. I tried to verify via `systemctl` that `serial-getty@ttys0` had been generated, but it had not.

I then used @davidak's solution instead and added `systemd.services."serial-getty@ttyS0"` to the VM's configuration, rebuild, reboot, and still no `virsh console` to get to the LUKS passphrase input, but after using `virt-viewer` to enter the passphrase `virsh console` started showing the rest of the boot process and subsequent login prompt, etc. Checking for `serial-getty@ttys0` was also successful.

I then checked if enabling GRUB's early console activation would work as stated in 20.03's manual, using:
```
boot.loader.grub.extraConfig = ''
      serial --unit=0 --speed=115200 --word=8 --parity=no --stop=1
      terminal_input --append serial
      terminal_output --append serial
'';
```

This worked and using `virsh console` I was able to see the GRUB boot menu and then the LUKS passphrase prompt. I then entered the passphrase and the boot continued as expected and shortly after a login prompt was available on the console.

Just to test things out, I've then removed the explicit addition of `systemd.services."serial-getty@ttys0"`, rebuild, rebooted, and confirmed that only the GRUB menu was visible via `virsh console` and no LUKS passphrase prompt. I then added the original solution via `boot.kernelParams`, rebuild, rebooted, and now I suddenly also got the LUKS passphrase prompt on the console. So I checked if `serial-getty@ttys0` was generated, and now it was.

Finally, I removed GRUB's `extraConfig` so that only `boot.kernelParams` was left over, rebuild, rebooted, and now `virsh console` gives me no GRUB menu, but does give me a LUKS prompt.

I don't know why it's behaving like this, but I hope someone might come up with an idea and finds this write-up useful.

Thank you!
