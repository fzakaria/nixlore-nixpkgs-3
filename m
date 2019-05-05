From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: shutdown always times out
Date: Sun, 05 May 2019 01:02:44 +0000
Message-ID: <60955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60955
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Seems cerbere and systemd have a [bit of a quarrel](https://github.com/elementary/cerbere/issues/6)
and we usually have to wait the default `DefaultTimeoutStopSec` which is pretty long (90s).

As a workaround I think we can do what they've done upstream with systemd's config
```nix
systemd.extraConfig = ''
  DefaultTimeoutStopSec=25s
'';
```

Or any lower value that you think is appropriate.

I'm avoiding putting that kind of configuration in the Pantheon module because it should
be up to the user to do this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60955
