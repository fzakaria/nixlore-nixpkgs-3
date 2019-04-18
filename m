From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/digital-ocean-image: init
Date: Thu, 18 Apr 2019 10:15:04 +0000
Message-ID: <58464.rc276602287@nixpkgs.nixlore.dev>
In-Reply-To: <58464.rc276498653@nixpkgs.nixlore.dev>
References: <58464@nixpkgs.nixlore.dev> <58464.rc276498653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58464#discussion_r276602287
X-GitHub-Login: arianvp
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

Usually the pattern that people are used to , is:
```
# configuration.nix
{ imports = [ ./hardware-configuration.nix ]
}
```
right? At least, that is the standard `/etc/nixos/configuration.nix` that is being generated.

then just put the DO specific things in `/etc/nixos/hardware-configuration.nix`

It's not ideal because if people forget, the config won't work... but it is the same as on their laptops.

Other thing we could do is:
```
cp $userData /etc/nixos/do-userdata.nix
```
And then hardcode `/etc/nixos/configuration.nix` to be:
```
{ imports = [./do-userdata.nix  <nixpkgs....blah../do-config.nix> ]; }
```
Then people don't have to remember to include the `hardware-configuration` manually
