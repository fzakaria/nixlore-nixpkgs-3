From: "djvdorp" <djvdorp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Exec format error when trying to switch NixOS (16.09) architecture
Date: Wed, 12 Oct 2016 19:19:24 +0000
Message-ID: <19471.c253311250@nixpkgs.nixlore.dev>
In-Reply-To: <19471@nixpkgs.nixlore.dev>
References: <19471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19471#issuecomment-253311250
X-GitHub-Login: djvdorp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to do exactly what @rbvermaa suggested earlier (if I understand it correctly) but am hitting the same error again. Am I missing a step here? I have also read the `man nixos-rebuild` as suggested.

### Steps to reproduce
1. Change `nixpkgs.system` from `i686-linux` to `x86_64-linux` (see: https://github.com/djvdorp/nc110-nixos/commit/ed7a57258944ed886697a7e53660867a0dda81f4)
2. Run `nixos-rebuild boot`.
3. Get error:

```
building Nix...
/nix/store/wrnaqa0r2znx9vfnam843bgssar3ilzy-nixos-rebuild/bin/nixos-rebuild: line 317: /tmp/nixos-rebuild.Wheacu/nix/bin/nix-instantiate: cannot execute binary file: Exec format error
building the system configuration...
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 3: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 4: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 5: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 6: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 7: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 8: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 9: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 10: use: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 12: binmode: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 14: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 15: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 16: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 17: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 18: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 19: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 20: my: command not found
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 22: syntax error near unexpected token `('
/tmp/nixos-rebuild.Wheacu/nix/bin/nix-build: line 22: `my @instArgs = ();'
```
1. Wanted to do `reboot` afterwards as suggested, but never got this far because of the error.
