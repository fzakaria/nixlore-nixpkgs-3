From: "dysinger" <dysinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] VirtualBox Guest Additions fully working
Date: Mon, 31 Dec 2012 02:11:41 +0000
Message-ID: <238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238
X-GitHub-Login: dysinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was the work required to get things working with shared folders to the guest.  

Dbus was added to stop virtualbox guest service from bouncing. Virtualbox uses dbus to communicate.  Everything was patchelf-ed to include dbus.  mount.vboxsf was added back to the nix expression.  not sure why it went missing.  it's required to issue a mount -t vboxsf command successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/238
base-commit: 451974f679ae3f294ab4a6bfd4756bd78d48d5aa
