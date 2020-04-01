From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/vagrant-virtualbox-image: init
Date: Wed, 01 Apr 2020 08:01:49 +0000
Message-ID: <76071.rc401426224@nixpkgs.nixlore.dev>
In-Reply-To: <76071.patch.d6daf4509202@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev> <76071.patch.d6daf4509202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071#discussion_r401426224
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vagrant-guest.nix b/nixos/modules/virtualisation/vagrant-guest.nix
> @@ -0,0 +1,44 @@
> [...]
> +    # Vagrant uses an insecure shared private key by default
> +    openssh.authorizedKeys.keys = [
> +      "ssh-rsa AAAAB3NzaC1yc2EAAAABIwAAAQEA6NF8iallvQVp22WDkTkyrtvp9eWW6A8YVr+kz4TjGYe7gHzIw+niNltGEFHzD8+v1I2YJ6oXevct1YeS0o9HZyN1Q9qgCgzUFtdOKLv6IedplqoPkcmF0aYet2PkEDo3MlTBckFXPITAMzF8dJSIFo9D8HfdOV0IAdx4O7PtixWKn5y2hMNG0zQPyUecp4pzC6kivAIhyfHilFR61RGL+GPXQ2MWZWFYbAGjyiYJnAmCP3NOTd0jMZEnDkbUvxhMmBYSdETk1rRgm+R4LOzFUGaHqHDLKLX+FIPKcF96hrucXzcWyLbIbEgE98OHlnVYCzRdK8jlqm8tehUc9c9WhQ== vagrant insecure public key"
> +    ];
> +  };
> +
> +  security.sudo.configFile =
> +    ''

```suggestion
  security.sudo.configFile = ''
```
