From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document how to enable serial console tty
Date: Thu, 02 Apr 2020 13:18:27 +0000
Message-ID: <84105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84105
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to enable serial console tty in NixOS on a server, so i can still use the terminal even when i messed up the networking config. Sadly, it was not documented in the NixOS Manual how to do it.

So please add documentation for that to NixOS manual.

I found some hints in descriptions of options like `systemd.services.<name>.enable`:

>Note that `enable=true` does not make a unit start by default at boot; if you want that, see wantedBy.

and `systemd.services.<name>.wantedBy`:
>Units that want (i.e. depend on) this unit. The standard way to make a unit start by default at boot is to set this option to `[ "multi-user.target" ]`.

So the needed configuration looks like this:
```
  # start tty0 on serial console
  systemd.services."serial-getty@ttyS0" = {
    enable = true;
    wantedBy = [ "getty.target" ]; # to start at boot
    serviceConfig.Restart = "always"; # restart when session is closed
  };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/84105
