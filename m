From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 23:24:31 +0000
Message-ID: <63773.rc314962520@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314962520
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -55,13 +55,13 @@ with lib;
> [...]
> -            "Type `sudo systemctl start display-manager' to\nstart the graphical user interface."}
> -      '';
> +    services.mingetty.helpLine = ''
> +      The "nixos" and "root" accounts have empty passwords.
> +      sshd can be started manually via 'systemctl start sshd'
> +      - remember to set a password, or add to ~/.ssh/authorized_keys first.
> +    '' + optionalString config.services.xserver.enable ''
> +          Type `systemctl start display-manager' to\nstart the graphical user interface.

```suggestion
          Type `sudo systemctl start display-manager' to\nstart the graphical user interface.
```
