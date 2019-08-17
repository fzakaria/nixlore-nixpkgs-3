From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 23:23:57 +0000
Message-ID: <63773.rc314962513@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314962513
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -55,13 +55,13 @@ with lib;
> [...]
> -        The "nixos" and "root" account have empty passwords.  ${
> -          optionalString config.services.xserver.enable
> -            "Type `sudo systemctl start display-manager' to\nstart the graphical user interface."}
> -      '';
> +    services.mingetty.helpLine = ''
> +      The "nixos" and "root" accounts have empty passwords.
> +      sshd can be started manually via 'systemctl start sshd'
> +      - remember to set a password, or add to ~/.ssh/authorized_keys first.

How about
```
The "nixos" and "root" accounts have empty passwords.

Type `sudo systemctl start sshd` to the SSH daemon.
You then must set a password for either "root"  or "nixos" with `passwd` to be able to login.
```

That's inline to what's in the manual, but we don't have an entry there about `authorized_keys`.
Also it may become confusing as to which `authorized_keys` file to add to since it could either be `root`'s home or `nixos`'s.
