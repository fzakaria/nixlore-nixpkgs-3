From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sun, 18 Aug 2019 00:04:09 +0000
Message-ID: <63773.rc314963595@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963595
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -55,13 +55,15 @@ with lib;
> [...]
> -        The "nixos" and "root" account have empty passwords.  ${
> -          optionalString config.services.xserver.enable
> -            "Type `sudo systemctl start display-manager' to\nstart the graphical user interface."}
> -      '';
> +    services.mingetty.helpLine = ''
> +      The "nixos" and "root" accounts have empty passwords.
> +
> +      Type `sudo systemctl start sshd` to the SSH daemon.

```suggestion
      Type `sudo systemctl start sshd` to start the SSH daemon.
```
