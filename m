From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sun, 06 Apr 2014 19:59:29 +0000
Message-ID: <1119.c39678762@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-39678762
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chexxor: I do not have `services.dbus.enable = true;` in my configuration.nix, but something does enable it:

```
$ nixos-option services.dbus.enable
true
```

Actually, I would expect lots of things to break without dbus, so now I wonder why it hasn't been automatically enabled for you.

Anyway, it seems you have discovered a packaging bug in the libvirtd service module; we should make `virtualisation.libvirtd.enable = true;` set `services.dbus.enable = true;`.

I will fix that.
