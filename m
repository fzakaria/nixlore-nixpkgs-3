From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sun, 18 Aug 2019 00:04:45 +0000
Message-ID: <63773.rc314963616@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314963616
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -55,13 +55,15 @@ with lib;
> [...]
> +    services.mingetty.helpLine = ''
> +      The "nixos" and "root" accounts have empty passwords.
> +
> +      Type `sudo systemctl start sshd` to the SSH daemon.
> +      You then must set a password for either "root" or "nixos"
> +      with `passwd` to be able to login.
> +    '' + optionalString config.services.xserver.enable ''
> +          Type `sudo systemctl start display-manager' to\nstart the graphical user interface.

The indentation here looks a bit larger than standard.
