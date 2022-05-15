From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support declarative container options in imperative setup
Date: Sun, 15 May 2022 07:51:57 +0000
Message-ID: <18355.c1126880523@nixpkgs.nixlore.dev>
In-Reply-To: <18355@nixpkgs.nixlore.dev>
References: <18355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18355#issuecomment-1126880523
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's worth taking a look at [microvm](https://github.com/astro/microvm.nix), which is setting up vm options as nixos modules:

```nix
outputs = { self, nixpkgs, microvm }: {
    # Example nixosConfigurations entry
    nixosConfigurations.my-microvm = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        # Include the microvm module
        microvm.nixosModules.microvm
        # Add more modules here
        {
          networking.hostName = "my-microvm";
          microvm.hypervisor = "cloud-hypervisor";
        }
      ];
    };
  };
```

It should be possible to create a module defining container options, to be put _inside_ the container definition, as microvm is doing
