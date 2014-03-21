From: "VShell" <VShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg fails to run by default when run under KVM
Date: Fri, 21 Mar 2014 13:47:52 +0000
Message-ID: <1994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1994
X-GitHub-Login: VShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KVM emulates a cirrus video card by default (on my Debian Wheezy host system), which NixOS's kernel picks up as belonging to the cirrus kernel module. Xorg then fails when loading, as its cirrus driver assumes that the cirrus kernel module is not loaded. Blacklisting the cirrus kernel module allows Xorg to load.

@vcunat added in a package for the modesetting driver, which works with the cirrus kernel module, except that both the KDE taskbar and Konsole have severe rendering issues.

I've checked Debian under KVM, and it does not ship with the cirrus kernel module, with its Xorg successfully using the cirrus driver. I've also checked NixOS 13.10, which works and matches Debian's behaviour (no cirrus kernel module, Xorg using cirrus driver).

To match old behaviour, disable CONFIG_DRM_CIRRUS_QEMU in the kernel config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1994
