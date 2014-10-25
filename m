From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrong pulseaudio started by KDE
Date: Sat, 25 Oct 2014 19:11:14 +0000
Message-ID: <4663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4663
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to use bluez/avahi support in Pulseaudio and here is the issue.

In `all-packages.nix` there are `pulseaudio` and `pulseaudioFull`, the first one comes without bluez and avahi because there is no point in including support for them when pulseaudio is built as a dependency of other derivations (according to a comment). But the pulseaudio module in NixOS adds `pulseaudioFull` to the system environment, so it might seem that everything is OK. But.

When I log into my system pulseaudio is launched by someone else, not me. I believe it is being autostarted when KDE (phonon) tries to connect to it. Well, because KDE knows nothing about my great pulseaudio with bluez and avahi support it spawns the other one.

I’m not really sure how to fix this. looks like the only way to go is disabling pulseaudio autostart by default and spawning it explicitly from the session init scripts or something. (BTW I wasn’t following systemd development lately, so how far are we from using systemd as the user session manager?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4663
