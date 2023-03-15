From: "ezracelli" <ezracelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Wed, 15 Mar 2023 15:21:08 +0000
Message-ID: <78031.c1470206814@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-1470206814
X-GitHub-Login: ezracelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this may have cropped up again? I'm on unstable (5a1dc8acd977ff3dccd1328b7c4a6995429a656b), and getting the following:

```console
$ cat /etc/nixos/configuration.nix | grep "amdgpu"
  services.xserver.videoDrivers = [ "amdgpu-pro" ];
```

```console
# nixos-rebuild switch --flake /etc/nixos#nixos
building the system configuration...
error: attribute 'name' missing

       at /nix/store/nbp8axqsz7zbkd03zia0v60jhi382ly9-source/pkgs/servers/x11/xorg/overrides.nix:653:67:

          652|           }
          653|         else throw "unsupported xorg abiCompat ${abiCompat} for ${attrs_passed.name}";
             |                                                                   ^
          654|
       Did you mean pname?
(use '--show-trace' to show detailed location information)
```

The error message seems to be due to #167893, but looks like it's _trying_ to throw this error.

- `amdgpu-pro` has version `21.30` (note, there is actually a new version `22.40` out)
- `"amdgpu-pro"` driver sets `abiCompat = "1.20"`
- `xorg-server` has version `21.1.7`

#### Metadata

```console
$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.18, NixOS, 23.05 (Stoat), 23.05.20230312.5a1dc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
