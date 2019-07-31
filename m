From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Wed, 31 Jul 2019 15:16:31 +0000
Message-ID: <58464.rc309279602@nixpkgs.nixlore.dev>
In-Reply-To: <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.patch.f36ec610e603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r309279602
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +            if [[ -n "$channels" ]]; then
> +              printf "%s" "$channels" > /root/.nix-channels
> +              nix-channel --update
> +            fi
> +
> +            echo "setting configuration from Digital Ocean user data"
> +            cp "$userData" /etc/nixos/configuration.nix

As was previously suggested by arianvp:

```suggestion
            cp "$userData" /etc/nixos/do-userdata.nix
            echo '{ modulesPath, ... }: {
              imports = [
                ./do-userdata.nix
                (modulesPath + "/virtualisation/digital-ocean-config.nix")
              ];
            }' > /etc/nixos/configuration.nix
```
(not necessarily suggesting that the template config be inlined like that but within the constraints of github review ui...)
