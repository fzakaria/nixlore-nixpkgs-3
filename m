From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a programs.podman module
Date: Sat, 22 Jun 2019 11:24:22 +0000
Message-ID: <54925.rc296442989@nixpkgs.nixlore.dev>
In-Reply-To: <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
References: <54925@nixpkgs.nixlore.dev> <54925.patch.510c66aa4d74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54925#discussion_r296442989
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/podman.nix b/nixos/modules/programs/podman.nix
> @@ -0,0 +1,110 @@
> [...]
> +          "portMappings": true
> +        }
> +      }
> +    ]
> +}
> +    '';
> +
> +    environment.systemPackages = with pkgs; [ cfg.package cfg.conmonPackage cfg.runcPackage ];

I also added `slirp4netns` here, other wise I get the following error when running `prodman run` in rootless mode:

```
ERRO[0000] could not find slirp4netns, the network namespace won't be configured: exec: "slirp4netns": executable file not found in $PATH
```
