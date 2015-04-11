From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: modifying a service in systemd.user.services does not cause daemon-reload
Date: Sat, 11 Apr 2015 22:10:39 +0000
Message-ID: <7326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7326
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went through this process
- modified existing systemd user service description in `/etc/nixos/configuration.nix`
- ran `nixos-rebuild switch`
- as user, ran `systemctl --user start $MYSERVICE`
  it failed, due to a misconfiguration in the old description
- ran `systemctl --user daemon-reload`
- again ran `systemctl --user start $MYSERVICE`
  this time it worked

daemon-reload should probably run automatically when a service is changed. there may be an analogous problem for systemwide services as well

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7326
