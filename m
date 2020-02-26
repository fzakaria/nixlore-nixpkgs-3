From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-suspend.service doesn't support lib/systemd/system-sleep dropins
Date: Wed, 26 Feb 2020 18:47:34 +0000
Message-ID: <81136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81136
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The docs say
> Note that scripts or binaries dropped in /usr/lib/systemd/system-sleep/ are intended for local use only and should be considered hacks. If applications want to react to system suspend/hibernation and resume, they should rather use the Inhibitor interface[1].

and we don't link these at /etc/systemd/system-sleep if they exist in package in systemd.packages.
I don't really think we should encourage this since it says **this is a hack**, but it's worth noting in the tracker at least, if anyone notices this, they will not work.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/81136
