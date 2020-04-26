From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker-containers: Rename to virtualisation.oci-containers.containers
Date: Sun, 26 Apr 2020 12:21:42 +0000
Message-ID: <85933.c619541064@nixpkgs.nixlore.dev>
In-Reply-To: <85933@nixpkgs.nixlore.dev>
References: <85933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85933#issuecomment-619541064
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Concretely:

I would suggest adding this to the module:

1. add an option called `virtualisation.oci-containers.backend` which can either be `docker` or `podman`

2. add the following `mkChangedOptionModule` (as opposed to the current `mkRenameOptionModule`) so that existing `docker-containers` modules get automatically translated to `virtualisaiton.oci-containers` whilst issueing a warning to the user, but still use docker:

```nix
    (lib.mkChangedOptionModule
      [ "docker-containers"  ]
      [ "virtualisation" "oci-containers" ]
      (oldcfg: lib.mkMerge [
        oldcfg 
        {backend = "docker";}
      ]))
```


3. in the test suite; we can test both backends to make sure there weren't any regressions between the two.

4. In the future we could decide to deprecate the `docker` backend and remove it. Add assertion that docker backend doesn't work with `cgroupv2` flag in systemd etc..


This seems to both make @adisbladis happy as we dont have to maintain two modules and @denibertovic happy as they can keep using docker and get a hint on how to migrate.
