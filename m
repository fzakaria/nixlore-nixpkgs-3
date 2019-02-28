From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Thu, 28 Feb 2019 07:24:40 +0000
Message-ID: <55656.c468166404@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-468166404
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I'm very confused to why this doesn't work:
```nix
    # List packages installed in system profile. To search by name, run:
    # $ nix-env -qaP | grep wget
    environment.systemPackages = with pkgs; [
      # things
      (vagrant.override (oldAttrs: rec {
        withLibvirt = false;
      }))
      # more things
    ];
```

It fails on building libguestfs.
