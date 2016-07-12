From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Override options of modules (documentation wanted)
Date: Tue, 12 Jul 2016 12:24:42 +0000
Message-ID: <16884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16884
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to override config.systemd.services.hydra-init as defined in
https://github.com/NixOS/hydra/blob/master/hydra-module.nix without modifying that file directly. 

In particular, I would like to just add some string in front of the current value. 

In an imperative language this would be:
- read config.systemd.services.hydra-init.preStart into variable tmp
- write config.systemd.services.hydra-init.preStart with value "MY CHANGES" + ${tmp}

In Nix, there is e.g. mkForce, but it doesn't allow to use the old value. 

Next to merely copying and pasting, I would like to run tools like 'sed' on the value of  config.systemd.services.hydra-init.preStart in order to do more complicated overrides. 

Is this currently impossible to do?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16884
