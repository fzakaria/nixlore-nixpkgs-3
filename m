From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vino remote control is not working
Date: Sun, 18 Oct 2015 22:03:16 +0000
Message-ID: <10466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10466
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vino, the VNC server integrated within Gnome 3, is only allowing read-only mode, even if remote control is enabled. I tried Vino in Arch Linux and it worked as expected, so I compared the dependencies of Vino in Arch Linux with those of NixOS and apparently some dependencies were missing. After installing them I got the same error I got on Arch Linux initially (which made me hopeful), namely that the encryption mechanism implemented in Vino is not supported by most VNC clients. The solution to that problem is to disable the encryption in Vino, which is impossible to do from within the settings menu, it can only be done using dconf. However this entry, together with a few others, is missing from NixOS when viewing the entries under remote_control in the dconf editor.

I did compare the build script of Arch Linux with that of NixOS, but there is nothing special about it, so doubt it has anything to do with how Arch Linux configured it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10466
