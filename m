From: "CMB" <CMB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: race conditions from simultaneous autologin of nixos user in the install ISO
Date: Thu, 10 Oct 2019 23:09:04 +0000
Message-ID: <70945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70945
X-GitHub-Login: CMB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue applies specifically to release 19.09 of the NixOS minimal
installation CD.  I have not noticed it in previous releases.

While remastering the NixOS 19.09 installation ISO to work under a Xen
environment for Prgmr.com customers,
I noticed that the nixos user was automatically logged in to three separate
consoles: ttyS0, hvc0, and tty1. Code in `/etc/profile` is ran at login for the
nixos user, and there are race conditions when this code is executed
concurrently for multiple simultaneous logins.
This leads to some baffling error messages like:

    ln: failed to create symbolic link '/home/nixos/.nix-profile': File exists
    rm: cannot remove '/home/nixos/.nix-defexpr': Is a directory

I did not notice that the races resulted in anything destructive happening,
but the error messages were enough to convince me that I should prevent the
nixos user from being logged in automatically on more than one console.
Since only the serial console is available to the sort of VPSes that will be
using the remastered CD, I worked around the issue by preventing autologin on
the extra consoles. It can be done by adding extra command line parameters to
the kernel command line, such as:

    systemd.mask=getty@tty1.service systemd.mask=serial-getty@hvc0.service

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70945
