From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot nixos-install using other channels
Date: Thu, 07 Jun 2018 01:04:35 +0000
Message-ID: <35362.c395260347@nixpkgs.nixlore.dev>
In-Reply-To: <35362@nixpkgs.nixlore.dev>
References: <35362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35362#issuecomment-395260347
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. The [source](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/tools/nixos-install.sh#L94) code suggests that `--option` gets passed to `nix build`.

As a work-around you can build the system directly with `nix-build` and then pass that system to `nixos-install` to finish the installation. Something like this:
```
nix-build -I nixos-config=/mnt/etc/nixos/configuration.nix '<nixos>' --option extra-binary-caches http://my-server:8080 --option require-sigs -A system
nixos-install --system ./result
rm ./result
```
