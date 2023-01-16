From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hide boot messages when plymouth is enabled
Date: Mon, 16 Jan 2023 21:11:29 +0000
Message-ID: <32556.c1384554555@nixpkgs.nixlore.dev>
In-Reply-To: <32556@nixpkgs.nixlore.dev>
References: <32556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-1384554555
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://www.youtube.com/watch?v=4_C8l3YhGwM

Most of that appears to be grub showing stuff, which happens before even the Linux kernel takes over, and won't be affected by any of the systemd/plymouth configuration. That's up to configuring grub.

After grub finishes "booting the kernel" you get a blank screen for a while, which I assume is most of stage 1. It's blank because you've disabled all logging for that portion of the boot - ideally plymouth would start much earlier here, so you don't need to disable stage 1 logging (and can make it visible through escape).

Finally just before stage 1 hands over to stage 2 plymouth finally starts (so that it can ask for decryption stuff), but as lightdm takes over you get tty1 flickering again. I'm pretty sure it's possible to resolve that as well, I've seen fedora systems boot without that flicker.

I think the current state is:

- [x] You can make the system boot without showing the boot manager
  - To achieve this use systemd-boot
  - OR configure grub to be hidden by default:
    ```nix
    {
      boot.loader = {
        timeout = 5; # The default, I recommend making this shorter
        grub = {
          extraConfig = ''
            set timeout_style=hidden
          '';
          # Because it still draws that image otherwise
          splashImage = null;
        };
      };
    }
    ```
- [x] You can, with caveats, make the system fully boot with plymouth from (late) stage1
  - [x] Completely feasible without full disk encryption, just set `boot.plymouth.enable = true;`
  - [ ] With full disk encryption, currently requires the experimental `boot.initrd.systemd`
- [ ] You can kind of hack the boot such that it shows no boot logs during stage1 to get a console-log free boot
  - See [above](https://github.com/NixOS/nixpkgs/issues/32556#issuecomment-1378261367)
  - This is definitely not optimal
- [ ] You cannot make the system boot without flickering the tty for a bit before your display manager starts
