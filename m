From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "i3: add `configFile` to enable cutom configuration locations"
Date: Sun, 02 Jul 2017 19:31:48 +0000
Message-ID: <27046.c312512086@nixpkgs.nixlore.dev>
In-Reply-To: <27046@nixpkgs.nixlore.dev>
References: <27046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27046#issuecomment-312512086
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  people using Nix without NixOS have the possibility to amend the configuration file using config.nix

Users can configure i3 by making a wrapper script which passes `-c`.

> the change is analogous to the structure of packages like termite (optional configFile argument, symlinkJoin expression), so this would be more consistent

I'm not convinced termite is consistent with the rest of nixpkgs. There are a few cases like this, but they are few. Most notable ones embed their config at compile time, making it mandatory. The advantages here, minimal.

I'm a fairly firm -1 on your change, and a hard -1 on removing the nixos option.

One notable huge advantage to something like:

```
  environment.etc."my-i3-config".source = ./myconfig;
  services.xserver.windowManager.i3 = {
    enable = true;
    configFile = "/etc/my-i3-config";
  };
```

is a nixos-rebuild switch can take effect without restarting display-manager, just via `$mod+Shift+p`.
