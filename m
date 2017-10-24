From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Accessibility: blind user unable to install nixos
Date: Tue, 24 Oct 2017 12:57:33 +0000
Message-ID: <30760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30760
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Background

We recently had a user on the IRC channel who couldn't get nixos working in qemu because syslinux and later on `systemd-vconsole-setup` insisted on setting graphical modes, which cannot be used with qemu's `-display curses`. (log at https://botbot.me/freenode/nixos/msg/92631760/ )

I eventually worked out that using `-nographic` for qemu gets grub to run in text mode, which allows editing the command line to add `console=ttyS0` and using the installer in text mode. I wasn't able to help the user with this because they had already left, however.

#### Suggestions

It would be good to consider accessibility more overall. Some changes I think would be sensible:

 - Make sure the bootloaders for the installer run in text mode
   - I think systemd-boot uses text mode? I don't know enough about EFI to know if there is even a text mode for EFI.
   - The graphics displayed by syslinux aren't even very pretty! We could really disable that IMHO.
 - Allow disabling `systemd-vconsole-setup`, and disable it by default in the installer. Document the option in the generated config, and suggest `systemctl start systemd-vconsole-setup` in the installation instructions in the manual for sighted people.
 - Enable a console on the serial port by default? I don't see any downside to this, but I don't know much about it either.

These steps are pretty simple and should make installing nixos a lot easier on vision-impaired users as far as I understand. Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30760
